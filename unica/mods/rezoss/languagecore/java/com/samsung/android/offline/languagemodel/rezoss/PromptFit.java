// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 ssch71
package com.samsung.android.offline.languagemodel.rezoss;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Fits long summary inputs into the 384-token prompt of ss_llm_1b.
 *
 * Call transcripts easily exceed max_prompt_size, and Language Core 2.0.00.4
 * then answers "Input is too long" (1026). Called from OndevicePack.inference
 * right before the token-count check: for "summarize" requests it drops
 * repeated transcript lines (call recordings often carry every utterance twice,
 * once per side) and then removes lines from the middle, keeping the start and
 * the end of the conversation, until the prompt fits. Everything goes through
 * reflection so this builds without the app's classes.
 */
public final class PromptFit {
    private static final String IN = "[{<(Input)>}]\n";
    private static final String OUT = "\n\n[{<(Summary)>}]";
    private static final int MARGIN = 6;

    private PromptFit() {}

    public static void fit(Object pack, Object policy, Object request) {
        try {
            Object type = call(request, "getType");
            if (type == null || !"summarize".equals(type.toString())) return;
            String prompt = (String) call(policy, "getPrompt");
            if (prompt == null) return;
            int a = prompt.indexOf(IN), b = prompt.indexOf(OUT);
            if (a < 0 || b < a) return;
            Object engine = call(pack, "getModelEngine");
            Object params = call(pack, "getParameterManager");
            int max = Math.min(384, ((Number) call(params, "getMaxToken", type)).intValue()) - MARGIN;
            String head = prompt.substring(0, a + IN.length()), tail = prompt.substring(b);
            // AiCore hands over nicknames with JSON-escaped slashes ("M1 \/ ...")
            List<String> lines = dedupe(scrub(prompt.substring(a + IN.length(), b).replace("\\/", "/").split("\n")));
            String out = head + join(lines) + tail;
            int count = tokens(engine, out);
            for (int guard = 0; count > max && guard < 200; guard++) {
                if (lines.size() > 2) {
                    int per = Math.max(1, (count - (tokens(engine, head + tail))) / lines.size());
                    int drop = Math.min(lines.size() - 2, Math.max(1, (count - max + per - 1) / per));
                    int from = (lines.size() - drop) / 2;
                    List<String> next = new ArrayList<String>(lines.subList(0, from));
                    next.addAll(lines.subList(from + drop, lines.size()));
                    lines = next;
                } else {
                    String s = join(lines);
                    int cut = Math.max(1, s.length() * (count - max) / Math.max(1, count) + 4);
                    if (s.length() <= cut) { lines = new ArrayList<String>(); }
                    else { lines = new ArrayList<String>(); lines.add(s.substring(0, s.length() - cut)); }
                }
                out = head + join(lines) + tail;
                count = tokens(engine, out);
            }
            call(policy, "setPrompt", out);
        } catch (Throwable t) {
            // Leave the request untouched; the stock length check still applies.
        }
    }

    /**
     * Carrier/bank texts are mostly boilerplate the 1B model latches onto: links,
     * "[Web발신]" tags, pointer glyphs and a "<제목: ...>" header repeating the body.
     */
    static String[] scrub(String[] src) {
        List<String> out = new ArrayList<String>();
        for (String line : src) {
            // ad opt-out footers ("무료수신거부080-...") and bare phone numbers:
            // the model turned "무료수신거부" into "무료 수기로 받을 수 있다"
            if (line.matches(".*(수신\\s*거부|무료\\s*거부|수신\\s*차단|opt.?out|unsubscribe).*")
                    || line.matches("(?i).*\\b080-?\\d{3,4}-?\\d{4}.*")
                    || line.trim().matches("[+\\d\\s().\\-]{7,}")) continue;
            boolean link = line.matches(".*https?://.*");
            String l = line.replaceAll("<?https?://[^\\s>]+>?", "")
                    .replaceAll("^\\s*\\((광고|AD)\\)\\s*", "")
                    .replaceAll("\\*\\*|__|~~|`", "")          // Discord markdown
                    .replaceAll("\\\\([_*~`|])", "$1")
                    .replaceAll(":[a-z0-9_+\\-]{2,30}:", "")      // :note: shortcodes
                    .replaceAll("\\[(Web발신|국제발신|국외발신|웹발신)\\]", "")
                    .replaceAll("<제목:\\s*(.+?)>", "$1")
                    .trim().replaceAll("^([^:]{0,20}:\\s*)?[☞▶►→▷※·•\\-]+\\s*", "$1")
                    .trim();
            if (l.replaceAll("[\\p{Punct}\\s]", "").isEmpty()) continue;
            if (link && l.length() < 15) continue;          // "LTE 요금제 <link>"
            out.add(l);
        }
        // a "[데이터 추가충전]" header whose items were links only
        while (!out.isEmpty() && out.get(out.size() - 1).matches("\\[[^\\]]+\\]")) out.remove(out.size() - 1);
        return out.toArray(new String[0]);
    }

    static List<String> dedupe(String[] src) {
        List<String> kept = new ArrayList<String>();
        String prev = null;
        for (String line : src) {
            String n = norm(line);
            if (n.isEmpty()) continue;
            if (prev != null && (n.equals(prev) || similar(n, prev))) continue;
            kept.add(line.trim());
            prev = n;
        }
        return kept;
    }

    private static String norm(String line) {
        int c = line.indexOf(" : ");
        String s = c >= 0 && c < 12 ? line.substring(c + 3) : line;
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (Character.isLetterOrDigit(ch)) b.append(Character.toLowerCase(ch));
        }
        return b.toString();
    }

    private static boolean similar(String x, String y) {
        if (x.length() < 4 || y.length() < 4) return false;
        Set<String> gx = grams(x), gy = grams(y);
        int inter = 0;
        for (String g : gx) if (gy.contains(g)) inter++;
        int union = gx.size() + gy.size() - inter;
        return union > 0 && inter * 10 >= union * 7;
    }

    private static Set<String> grams(String s) {
        Set<String> g = new HashSet<String>();
        for (int i = 0; i + 2 <= s.length(); i++) g.add(s.substring(i, i + 2));
        return g;
    }

    private static String join(List<String> lines) {
        StringBuilder b = new StringBuilder();
        for (String l : lines) { if (b.length() > 0) b.append('\n'); b.append(l); }
        return b.toString();
    }

    private static int tokens(Object engine, String s) throws Exception {
        return ((Number) call(engine, "getTokenCount", s)).intValue();
    }

    private static Object call(Object o, String name, Object... args) throws Exception {
        for (Method m : o.getClass().getMethods()) {
            if (!m.getName().equals(name) || m.getParameterTypes().length != args.length) continue;
            return m.invoke(o, args);
        }
        throw new NoSuchMethodException(name);
    }

    /**
     * Call Assistant and Voice Recorder only accept call summaries laid out as
     * "Keywords: a, b" and "Summary: ..." lines (otherwise "no keywords" /
     * summary failed). The summary LoRA writes that layout; when the model
     * still answers with plain text, rebuild the layout here. Called first in
     * PostProcessManager.runPostProcess; only prompts that ask for the two
     * keywords (summarization.call) are touched. A repeated answer is cut off.
     */
    public static String fixSummary(String out, Object request, Object policy) {
        try {
            if (out == null) return null;
            Object type = call(request, "getType");
            if (type != null && ("reply_config".equals(type.toString()) || "reply".equals(type.toString()))) replyDone(request);
            if (type != null && "reply_config".equals(type.toString())) {
                String json = replyJson(out, (String) call(policy, "getPrompt"));
                if (json != null) return json;
            }
            if (type == null || !"summarize".equals(type.toString())) return out;
            String prompt = (String) call(policy, "getPrompt");
            if (prompt == null) return out;
            String digest = takeDigest(prompt);
            if (digest != null) return digest;
            if (!isCallSummary(prompt)) { remember(prompt, out); return cleanNote(out, prompt); }
            String t = out.trim();
            // a second "Keywords:" means the model started over; keep the first answer
            int k = t.indexOf("Keywords:"), again = k < 0 ? -1 : t.indexOf("Keywords:", k + 1);
            if (again > 0) t = t.substring(0, again).trim();
            if (t.contains("Keywords:") && t.contains("Summary:"))
                return checkCall(t.replaceAll("\\n{2,}", "\n"), body(prompt));
            String body = t.replace("Keywords:", "").replace("Summary:", "").trim();
            if (body.length() == 0) return out;
            List<String> kw = new ArrayList<String>();
            for (String w : body.split("[^\\p{L}\\p{N}]+")) {
                w = stripParticle(w);
                if (w.length() >= 2 && !kw.contains(w)) kw.add(w);
                if (kw.size() == 2) break;
            }
            if (kw.isEmpty()) return out;
            if (kw.size() == 1) kw.add(kw.get(0));
            return "Keywords: " + kw.get(0) + ", " + kw.get(1) + "\nSummary: " + body;
        } catch (Throwable e) {
            return out;
        }
    }

    private static final String[] HOURS = {"한", "두", "세", "네", "다섯", "여섯", "일곱", "여덟", "아홉", "열", "열한", "열두"};

    /** "일곱 시" -> "7시", "3,000" -> "3000": times and sums compare equal however they are written. */
    static String numbers(String t) {
        t = t.replaceAll("(?<=\\d),(?=\\d)", "");
        for (int i = HOURS.length - 1; i >= 0; i--)
            t = t.replaceAll("(?<![가-힣])" + HOURS[i] + "\\s?시(?!간)", (i + 1) + "시");
        return t;
    }

    /**
     * Call and recording summaries: drop the lines the conversation does not
     * back up (a number, time or sum nobody said, broken characters, or mostly
     * words that never came up). If none is left, quote the line that says the
     * most instead.
     */
    static String checkCall(String out, String src) {
        int k = out.indexOf("Summary:");
        if (k < 0 || src.isEmpty() || !out.matches("(?s).*[가-힣]{2}.*")) return out;
        String said = numbers(src).toLowerCase(java.util.Locale.ROOT);
        StringBuilder keep = new StringBuilder();
        int all = 0, bad = 0;
        for (String line : out.substring(k + 8).trim().split("\\n|(?<=[함임됨음림옴봄])\\.\\s+")) {
            String l = line.trim();
            if (l.isEmpty()) continue;
            all++;
            // "오후 열 시" when only "열 시" was said
            for (String part : new String[]{"오전", "오후", "새벽", "아침", "저녁"})
                if (said.indexOf(part) < 0) l = l.replaceAll(part + "\\s?(?=[가-힣0-9]{1,3}\\s?시)", "");
            if (!backed(l, said)) { bad++; continue; }
            if (keep.length() > 0) keep.append('\n');
            keep.append(l.matches(".*[.!?]$") ? l : l + ".");
        }
        if (bad > 0) android.util.Log.i("RezossPromptFit", "call summary: dropped " + bad + "/" + all + " unbacked lines");
        if (keep.length() == 0) keep.append(tellingLine(src));
        return out.substring(0, k) + "Summary: " + keep;
    }

    static boolean backed(String line, String said) {
        if (garbled(line, said)) return false;
        String l = numbers(line).toLowerCase(java.util.Locale.ROOT);
        java.util.regex.Matcher m = java.util.regex.Pattern
                .compile("\\d+(?:시(?!간))?|[일이삼사오육칠팔구십백천만]{2,}\\s?원").matcher(l);
        String flat = said.replaceAll("\\s", "");
        while (m.find()) if (!flat.contains(m.group().replaceAll("\\s", ""))) return false;
        int all = 0, hit = 0;
        for (String w : l.split("[^\\p{L}\\p{N}]+")) {
            // words every summary uses say nothing about the call
            if (w.length() < 2 || w.matches("(상대방|하기로|기로|예정|다고|라고|통화|전화|안내|요청|확인|필요|해야|있음|없음|않음|했고|때문|이후|이전|이미|아직|함께|먼저|다시).*")) continue;
            all++;
            if (said.contains(w.substring(0, 2))) hit++;
        }
        return all == 0 || hit * 2 >= all;
    }

    /** The line of a call that carries the most: a time, a sum, a decision. */
    static String tellingLine(String src) {
        String best = "";
        int top = -1;
        for (String l : src.split("\n")) {
            String t = l.replaceAll("^(나|상대방)\\s?:\\s?", "").trim();
            int sc = Math.min(t.length(), 40) / 10;
            if (numbers(t).matches(".*\\d+.*")) sc += 4;
            if (t.matches(".*(할게|갈게|올게|드릴게|보자|만나|예정|까지|주세요|됩니다|됐습니다).*")) sc += 3;
            if (t.matches(".*[?？]\\s*$")) sc -= 2;
            if (sc > top) { top = sc; best = t; }
        }
        return best;
    }

    /**
     * Notification and note summaries: the model sometimes starts a second
     * take after a blank line, or restates a sentence it already wrote. Keep
     * the first take and drop sentences that repeat an earlier one.
     */
    static String cleanNote(String out) { return cleanNote(out, ""); }

    /*
     * The 1B model's worst mistake is swapping the kind of message: a question
     * told as a fact ("빌드 됐어?" -> "빌드가 됐다고 했다") or a fact as a
     * question, and numbers nobody wrote. A wrong summary is worse than the
     * message itself, so such output is not shown.
     */
    static final java.util.regex.Pattern ASKS = java.util.regex.Pattern.compile(
            "[?？]|(나요|까요|가요|어때|어떠세요|는지|(?<!니)까|니|냐|래)[ㅋㅎㅠㅜ~.! ]*$|분[ㅋㅎㅠㅜ~.! ]*$|왜|언제|어디|누가|누구|뭐|뭘|무슨|어떻|어떤|얼마|몇|혹시|부탁|주세|주실|줘|주라");
    static final java.util.regex.Pattern ASKED = java.util.regex.Pattern.compile(
            "묻|물었|물어|물으|궁금|찾았|부탁|요청|제안|달라|자고|냐고|는지|을지|할지|말지|확인|구했|구한|모집|추천");

    /** Broken UTF-8 from a cut token, or Cyrillic/Hanja/Thai/Arabic letters the input does not have. */
    static boolean garbled(String out, String in) {
        for (int i = 0; i < out.length(); i++) {
            char c = out.charAt(i);
            if (c == '\uFFFD') return true;
            Character.UnicodeScript u = Character.UnicodeScript.of(c);
            if (u != Character.UnicodeScript.CYRILLIC && u != Character.UnicodeScript.THAI
                    && u != Character.UnicodeScript.ARABIC && u != Character.UnicodeScript.HAN) continue;
            if (in.indexOf(c) < 0 && in.matches("(?s).*[가-힣].*") && out.matches("(?s).*[가-힣].*")
                    || in.indexOf(c) < 0 && u != Character.UnicodeScript.HAN) return true;
        }
        return false;
    }

    /* {word in the summary, its root, the opposite}: saying one where only the other was said */
    private static final java.util.regex.Pattern[][] OPPOSITE = opposites(
            "살이? ?.{0,8}쪘", "쪘|쪄|찌|찐|찔", "빠졌|빠지|빠진|빠짐|줄었",
            "올랐", "올랐|올라|오르|올린|올렸|인상", "내렸|내려|떨어|인하",
            "내렸|떨어졌", "내렸|내려|내린|떨어|인하", "올랐|올라|오르|인상",
            "늘었", "늘었|늘어|늘린", "줄었|줄어|줄인",
            "줄었", "줄었|줄어|줄인|빠", "늘었|늘어|늘린|쪘",
            "(아직|이걸|그걸|것을) 사는지", "사요|사나|살까|사도|사는", "팔아|파나|팔까|파는|팔려");

    private static java.util.regex.Pattern[][] opposites(String... r) {
        java.util.regex.Pattern[][] p = new java.util.regex.Pattern[r.length / 3][3];
        for (int i = 0; i < r.length; i++) p[i / 3][i % 3] = java.util.regex.Pattern.compile(r[i]);
        return p;
    }

    /**
     * Mistakes seen when one person splits a thought over two messages: the
     * opposite verb ("살 빠졌어" / "3키로" -> "3키로 쪘다"), an invitation
     * nobody made ("302호로" -> "302호로 오라고"), and a correction read as a
     * denial ("아니다 교환했어" -> "아니라고 했다").
     */
    static boolean turned(String out, String said, String lines) {
        for (java.util.regex.Pattern[] p : OPPOSITE)
            if (p[0].matcher(out).find() && !p[1].matcher(said).find() && p[2].matcher(said).find()) return true;
        if (java.util.regex.Pattern.compile("(^|\\s)오라고").matcher(out).find()
                && !java.util.regex.Pattern.compile("와|오[세라셔시면]|왔|올래|오렴|오도록|come", java.util.regex.Pattern.CASE_INSENSITIVE)
                        .matcher(said).find()) return true;
        return out.contains("아니라고 했") && java.util.regex.Pattern.compile("(?m)^(?:[^:\n]{1,40}: )?아니(다|야|,)?\\s+\\S").matcher(lines).find();
    }

    static boolean misread(String out, String lines) {
        if (garbled(out, lines)) return true;
        String said = "";
        boolean everyAsks = true, anyAsks = false;
        int n = 0;
        for (String l : lines.trim().split("\n")) {
            int c = l.indexOf(": ");
            String t = (c > 0 && c <= 40 ? l.substring(c + 2) : l).trim();
            said += " " + t;
            if (filler(t)) continue;
            n++;
            if (t.matches(".*[?？][^가-힣A-Za-z0-9]*[ㅋㅎㅠㅜ]*$")) anyAsks = true; else everyAsks = false;
            if (ASKS.matcher(t).find()) anyAsks = true;
        }
        if (n == 0) return false;
        boolean ko = out.matches("(?s).*[가-힣]{2}.*다[.!]?\\s*");   // the wording checks only know Korean
        if (ko && everyAsks && !ASKED.matcher(out).find()) return true;
        if (ko && !anyAsks && java.util.regex.Pattern.compile("물었|물으|묻").matcher(out).find()) return true;
        if (ko && turned(out, said, lines)) return true;
        String digits = lines.replaceAll("(?<=\\d),(?=\\d)", "");
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("\\d+").matcher(out.replaceAll("(?<=\\d),(?=\\d)", ""));
        while (m.find()) if (!digits.contains(m.group())) return true;
        return false;
    }

    /** The input when it is one person's short chat ("이름: 말" lines), else null. */
    static String oneSpeaker(String src) {
        if (src.isEmpty() || src.length() > 300) return null;
        String who = null;
        for (String l : src.split("\n")) {
            int c = l.indexOf(": ");
            if (c <= 0 || c > 24 || l.charAt(0) == '[') return null;
            String w = l.substring(0, c);
            if (who == null) who = w; else if (!who.equals(w)) return null;
        }
        return who == null ? null : src;
    }

    static String cleanNote(String out, String prompt) {
        // Discord channel tags come out as "#혔폈" (emoji bytes): "서버 #혔폈에서" -> "서버에서"
        out = out.replaceAll("\\s#(?!\\d)[^\\s]*?((?:에서|에게|에|의)?)(?=\\s|$)", "$1");
        String t = stripClaims(stripInvented(out.replace("\\/", "/"), prompt), prompt).trim();
        if (t.isEmpty()) return out;
        if (garbled(t, prompt)) {
            // half a character or a stray script: show the text itself, or drop those marks from a long summary
            String src = body(prompt).trim();
            if (src.length() < 600 && !src.isEmpty()) return src.replaceAll("\\s*\\n\\s*", " ");
            t = t.replaceAll("[^\\s]*\uFFFD[^\\s]*\\s?", "").trim();
        }
        String chat = oneSpeaker(body(prompt));
        if (chat != null && misread(t, chat)) return chat.substring(chat.lastIndexOf('\n') + 1);
        t = t.split("\\n\\s*\\n")[0].trim();
        t = grounded(t, prompt);
        t = direct(t);
        if (body(prompt).length() < 600) t = squeeze(dropPlace(dropDates(t, prompt), prompt), NOTE_CHARS);
        List<String> seen = new ArrayList<String>();
        StringBuilder b = new StringBuilder();
        for (String line : t.split("\n")) {
            StringBuilder l = new StringBuilder();
            for (String sentence : line.trim().split("(?<=[.?!。？！])\\s+")) {
                String n = norm(sentence);
                if (n.isEmpty()) continue;
                boolean dup = false;
                for (String o : seen) if (n.equals(o) || similar(n, o) || o.contains(n)) { dup = true; break; }
                if (dup) continue;
                seen.add(n);
                if (l.length() > 0) l.append(' ');
                l.append(sentence.trim());
            }
            if (l.length() == 0) continue;
            if (b.length() > 0) b.append('\n');
            b.append(l);
        }
        return b.length() > 0 ? b.toString() : t;
    }

    /**
     * Keep sentences whose words come from the input, and keep short inputs
     * (notifications, texts) to one or two sentences. The 1B model pads a
     * good first sentence with made-up advice ("네이버 예약을 받아 함께 받으면
     * 된다"); a word counts as grounded when the input has it, or for Hangul
     * its first two syllables (stems survive particles and endings).
     */
    static String grounded(String out, String prompt) {
        String src = body(prompt);
        if (src.isEmpty()) return out;
        String low = src.toLowerCase(java.util.Locale.ROOT);
        List<String> keep = new ArrayList<String>();
        String first = null;
        for (String sentence : out.split("(?<=[.?!。？！])\\s+|\\n")) {
            String se = sentence.trim();
            if (se.isEmpty()) continue;
            if (first == null) first = se;
            int all = 0, hit = 0;
            for (String w : se.toLowerCase(java.util.Locale.ROOT).split("[^\\p{L}\\p{N}]+")) {
                if (w.length() < 2) continue;
                all++;
                String key = Character.UnicodeBlock.of(w.charAt(0)) == Character.UnicodeBlock.HANGUL_SYLLABLES
                        ? w.substring(0, 2) : w;
                if (low.contains(key)) hit++;
            }
            if (all == 0 || hit * 10 >= all * 6) keep.add(se);
        }
        if (keep.isEmpty()) return first == null ? out : first;
        // short inputs get a short answer: one sentence, two if the first is tiny
        if (src.length() < 600) {
            int n = keep.get(0).length() < 25 && keep.size() > 1 ? 2 : 1;
            keep = keep.subList(0, n);
        }
        StringBuilder b = new StringBuilder();
        for (String k : keep) { if (b.length() > 0) b.append(' '); b.append(k); }
        return b.toString();
    }

    /**
     * State the fact instead of describing the notification:
     * "새 트윗을 올렸다는 알림이다." -> "새 트윗을 올렸다.",
     * "26일까지라는 안내다." -> "26일까지다.".
     */
    static String direct(String t) {
        String kinds = "(알림|안내|메시지|문자|메일|소식|공지|내용|연락)";
        return t.replaceAll("다는 " + kinds + "(이)?다(?=[.!]|$)", "다")
                .replaceAll("(?<=[가-힣0-9])(이)?라는 " + kinds + "(이)?다(?=[.!]|$)", "다")
                .replaceAll("다는 " + kinds + "(을|를|이|가) (받았|왔|보냈)다", "다");
    }

    /**
     * Drop a place or target the input never names: "bangdreamon_KR이
     * bangdreamon 서버에 새 트윗을 올렸다." -> "bangdreamon_KR이 새 트윗을
     * 올렸다.". An eojeol ending in 에/에서/에게/(으)로 whose stem is not in
     * the input goes, with a bare Latin word right before it ("bangdreamon").
     */
    static String dropPlace(String t, String prompt) {
        String low = body(prompt).toLowerCase(java.util.Locale.ROOT);
        // a translated message shares no words with its input, so nothing can be judged there
        if (low.replaceAll("[^가-힣]", "").length() < 5) return t;
        java.util.regex.Matcher m = java.util.regex.Pattern
                .compile("(?:(?<=^|\\s)[A-Za-z0-9_.@-]+\\s)?([가-힣A-Za-z0-9_]+?)(에서|에게|에|으로|로)\\s")
                .matcher(t);
        StringBuffer b = new StringBuffer();
        while (m.find()) {
            String stem = m.group(1).toLowerCase(java.util.Locale.ROOT);
            String key = stem.length() >= 2 && Character.UnicodeBlock.of(stem.charAt(0))
                    == Character.UnicodeBlock.HANGUL_SYLLABLES ? stem.substring(0, 2) : stem;
            boolean adverb = "로".equals(m.group(2)) && stem.matches(".*기|새|서|따|바|별|함부|그대|이대|제대|스스|앞으|실제|억지");
            if (key.length() < 2 || adverb || stem.matches(".*\\d.*") || stem.matches("때문|덕분|동안|다음|이후|이전|나중|뒤|후|전|중|안|이번|만") || low.contains(key)) m.appendReplacement(b, java.util.regex.Matcher.quoteReplacement(m.group()));
            else m.appendReplacement(b, "");
        }
        m.appendTail(b);
        return b.toString();
    }

    /**
     * Drop a date or deadline the input never gives: "올리브영에서 12월 31일까지
     * 최대 50% 할인" for an ad with no date. A date counts as given when the
     * input has its day number next to 일, /, . or -, e.g. "12/21".
     */
    static String dropDates(String t, String prompt) {
        String src = body(prompt);
        if (src.isEmpty()) return t;
        java.util.regex.Matcher m = java.util.regex.Pattern
                .compile("(?:(\\d{1,2})월\\s?)?(\\d{1,2})일(?:까지|부터|에|에는)?\\s?").matcher(t);
        StringBuffer b = new StringBuffer();
        while (m.find()) {
            String d = m.group(2), mo = m.group(1);
            boolean given = src.matches("(?s).*(?<!\\d)" + d + "\\s?일.*")
                    || (mo != null && src.matches("(?s).*(?<!\\d)" + mo + "\\s?[/.\\-]\\s?0?" + d + "(?!\\d).*"));
            m.appendReplacement(b, given ? java.util.regex.Matcher.quoteReplacement(m.group()) : "");
        }
        m.appendTail(b);
        return b.toString();
    }

    private static String body(String prompt) {
        if (prompt == null) return "";
        int a = prompt.indexOf(IN), b = prompt.indexOf(OUT);
        if (a < 0 || b < a) return prompt;
        return prompt.substring(a + IN.length(), b);
    }

    // Engagement the notification can't carry: Discord/X/Kakao don't put
    // reactions or like counts in the posted notification, yet the 1B model
    // likes to add "이 게시물에 좋아요를 누른 사람이 여럿 있다".
    private static final String[] CLAIMS = {"좋아요", "공감", "리트윗", "리포스트", "댓글",
            "조회수", "팔로워", "구독자", "반응", "하트", "like", "retweet", "repost",
            "comment", "views", "follower", "reaction", "いいね", "点赞", "评论"};

    static String stripClaims(String out, String prompt) {
        String src = prompt == null ? "" : prompt.toLowerCase(java.util.Locale.ROOT);
        StringBuilder b = new StringBuilder();
        for (String line : out.split("\n", -1)) {
            StringBuilder l = new StringBuilder();
            for (String sentence : line.split("(?<=[.?!。？！])\\s+")) {
                String low = sentence.toLowerCase(java.util.Locale.ROOT);
                int at = -1;
                for (String c : CLAIMS) {
                    int i = low.indexOf(c);
                    if (i >= 0 && !src.contains(c) && (at < 0 || i < at)) at = i;
                }
                String keep = sentence;
                if (at >= 0) {
                    // keep the clause before it: "...알렸고, 이 게시물에 좋아요..." -> "...알렸다."
                    int cut = Math.max(sentence.lastIndexOf(", ", at), sentence.lastIndexOf("，", at));
                    keep = cut > 0 ? sentence.substring(0, cut).trim() : "";
                    if (keep.endsWith("고")) keep = keep.substring(0, keep.length() - 1) + "다";
                    else if (keep.endsWith(" and")) keep = keep.substring(0, keep.length() - 4);
                    if (!keep.isEmpty() && !keep.matches(".*[.?!。？！]$")) keep += ".";
                }
                if (keep.isEmpty()) continue;
                if (l.length() > 0) l.append(' ');
                l.append(keep);
            }
            if (b.length() > 0) b.append('\n');
            b.append(l);
        }
        String r = b.toString().trim();
        return r.isEmpty() ? out : r;
    }

    // Hashtags and emoji the model tacks on ("📱💻#KT데이터잔량") that the input never had.
    static String stripInvented(String out, String prompt) {
        String src = prompt == null ? "" : prompt;
        StringBuilder b = new StringBuilder();
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("#[^\\s#]+").matcher(out);
        int last = 0;
        while (m.find()) {
            b.append(out, last, m.start());
            // "#318에서": an issue number keeps its particle
            String tag = m.group().matches("#\\d+[가-힣]*") ? m.group().replaceAll("[가-힣]+$", "") : m.group();
            if (src.contains(tag)) b.append(m.group());
            last = m.end();
        }
        b.append(out.substring(last));
        String t = b.toString();
        StringBuilder e = new StringBuilder();
        for (int i = 0; i < t.length(); ) {
            int cp = t.codePointAt(i);
            int ty = Character.getType(cp);
            boolean emoji = cp >= 0x1F000 || ty == Character.OTHER_SYMBOL || cp == 0xFE0F || cp == 0x200D;
            if (!emoji || src.contains(new String(Character.toChars(cp)))) e.appendCodePoint(cp);
            i += Character.charCount(cp);
        }
        return e.toString().replaceAll("[ \\t]{2,}", " ").replaceAll("(?m)[ \\t]+$", "");
    }

    // The "2 keywords" part of each summarization.call task line
    // (lora/prompts_summary.json): only those answers use "Keywords:/Summary:".
    private static final String[] CALL_MARKERS = {"키워드 2개", "2 keywords", "2个关键词",
            "キーワードを2つ", "2 palabras clave", "2 mots-clés", "2 Schlüsselwörter",
            "2 parole chiave", "2 palavras-chave"};

    private static boolean isCallSummary(String prompt) {
        for (String m : CALL_MARKERS) if (prompt.contains(m)) return true;
        return false;
    }

    private static final String[] PARTICLES = {"에서", "으로", "은", "는", "이", "가",
            "을", "를", "에", "로", "과", "와", "의", "도"};

    private static String stripParticle(String w) {
        for (String p : PARTICLES)
            if (w.endsWith(p) && w.length() > p.length()) return w.substring(0, w.length() - p.length());
        return w;
    }

    /**
     * Screen-off notification summaries reach this Language Core as
     * "action_point_summary", which its Type enum does not know; run them as
     * a plain summarize request instead. Called first in JsonUtil.parseRequest.
     */
    // Ss_llm_1b summary languages; AiCore tags notification summaries with the
    // language detected from the notification text, so an English message on a
    // Korean phone would be summarized in English.
    private static final Set<String> SUMMARY_LANGS = new HashSet<>(java.util.Arrays.asList(
            "ko", "en", "zh", "ja", "es", "fr", "de", "it", "pt"));

    public static String fixRequest(String json) {
        if (json != null && json.indexOf(RECALL_TASK) >= 0) return recallRequest(json);
        if (json != null && json.indexOf(REPLY_TASK) >= 0) return replyRequest(json);
        if (json == null || json.indexOf("action_point_summary") < 0) return json;
        String out = json.replaceAll("(\"type\"\\s*:\\s*\")action_point_summary\"", "$1summarize\"");
        if (out.equals(json)) return json;
        String sys = java.util.Locale.getDefault().getLanguage();
        if (SUMMARY_LANGS.contains(sys)) {
            out = out.replaceAll("(\"lang\"\\s*:\\s*\")[^\"]*\"", "$1" + sys + "\"");
        }
        out = unwrapContent(out);
        android.util.Log.i("RezossPromptFit", "action_point_summary -> summarize (" + sys + "): " + json);
        return out;
    }

    /*
     * Now Nudge recall (aioskernelservice, when its rules find nothing) sends
     * generic "RZRECALL" + the latest message. Run it on the extraction_schedule
     * slot, which now carries the recall LoRA (lora/recall_v1.npz), with the
     * exact prompt it was trained on. The answer is one line of action JSON.
     */
    static final String RECALL_TASK = "RZRECALL";
    static final String RECALL_PROMPT = "[{<(Task)>}]\n메시지에서 실행할 동작 하나를 JSON으로 뽑는다.\n\n[{<(Input)>}]\n";
    static final String RECALL_OUT = "\n\n[{<(Action)>}]\n";

    static String recallRequest(String json) {
        try {
            int k = json.indexOf("\"content\"");
            if (k < 0) return json;
            int q = json.indexOf('"', json.indexOf(':', k + 9));
            String content = readString(json, q, new int[1]);
            int a = content.indexOf("[{<(Input)>}]");
            if (a < 0) return json;
            int b = content.indexOf("[{<(", a + 13);
            String msg = content.substring(a + 13, b > a ? b : content.length()).trim();
            if (msg.isEmpty()) return json;
            if (msg.length() > 600) msg = msg.substring(msg.length() - 600);
            String app = "aioskernelservice";
            java.util.regex.Matcher r = java.util.regex.Pattern.compile("\"requestedApp\"\\s*:\\s*\"([^\"]+)\"").matcher(json);
            if (r.find()) app = r.group(1);
            android.util.Log.i("RezossPromptFit", "recall generic -> extraction_schedule (" + msg.length() + " chars)");
            return "{\"content\":" + quote(RECALL_PROMPT + msg + RECALL_OUT) + ",\"lang\":\"ko\",\"requestedApp\":\""
                    + app + "\",\"type\":\"extraction_schedule\"}";
        } catch (Throwable t) {
            return json;
        }
    }

    /*
     * One UI 9 keyboard "AI reply" (aioskernelservice) sends type "generic" with an
     * English task asking for {"negative","neutral","positive"} JSON. Generic runs on
     * the summary LoRA with the language detected from that English task, so the
     * 1B model summarized the chat and the keyboard waited forever. Ask the stock
     * smart-reply path instead (reply_config, its LoRA, the chat's language) and
     * shape its candidates into the JSON the keyboard parses.
     */
    private static final String REPLY_TASK = "Suggest three different replies";
    private static final java.util.Map<String, String> REPLY_PENDING =
            new java.util.concurrent.ConcurrentHashMap<String, String>();

    /*
     * Smart reply runs for every incoming chat notification (Smart Suggestions)
     * and every time the keyboard looks at a chat, so a busy group chat kept the
     * engine generating one n-best after another and the phone stuttered. Before
     * a reply request reaches the engine:
     * - with the keyboard's "Suggested replies" switch off nothing runs at all;
     * - a notification reply is turned away while another reply runs (up to
     *   REPLY_BUSY_MS), for the same conversation within REPLY_SAME_MS, and
     *   until REPLY_GAP_MS after the last reply of the same app finished;
     * - the keyboard is someone waiting for chips, so it always runs. Turning it
     *   away makes it drop the chips and ask again at once, several times a second.
     * A turned-away request becomes type "error", which the service answers at
     * once ("request is wrong") without running the model.
     *
     * OndevicePack parses every request twice, first on the binder thread to
     * queue it and then on the worker to run it. Only the second one may take
     * the slot (OndevicePack.inferenceModel calls gate), or each request finds
     * its own first pass running and is refused.
     */
    static final java.util.regex.Pattern REPLY_TYPE =
            java.util.regex.Pattern.compile("\"type\"\\s*:\\s*\"(reply|reply_config)\"");
    static final long REPLY_BUSY_MS = 15000, REPLY_SAME_MS = 30000, REPLY_GAP_MS = 10000;
    private static long replyStart, replyLastAt;
    private static int replyLastKey;
    private static final java.util.Map<String, Long> REPLY_DONE = new java.util.HashMap<String, Long>();

    /** The raw request, or an "error" request when this reply must not run. */
    public static String gate(String json) {
        try {
            if (json == null) return null;
            boolean keyboard = json.indexOf(REPLY_TASK) >= 0;
            if (!keyboard && !REPLY_TYPE.matcher(json).find()) return json;
            return gateReply(json, keyboard, repliesOff());
        } catch (Throwable t) {
            return json;
        }
    }

    static synchronized String gateReply(String json, boolean keyboard, boolean off) {
        long now = android.os.SystemClock.elapsedRealtime();
        String app = "?";
        java.util.regex.Matcher r = java.util.regex.Pattern.compile("\"requestedApp\"\\s*:\\s*\"([^\"]+)\"").matcher(json);
        if (r.find()) app = r.group(1);
        int k = json.indexOf("\"content\"");
        int key = (app + (k < 0 ? json : json.substring(k))).hashCode();
        String why = null;
        if (off) why = "switched off";
        else if (!keyboard && !"false".equals(prop("persist.rezoss.reply_gate"))) {
            Long done = REPLY_DONE.get(app);
            if (replyStart > 0 && now - replyStart < REPLY_BUSY_MS) why = "busy " + (now - replyStart) + " ms";
            else if (key == replyLastKey && now - replyLastAt < REPLY_SAME_MS) why = "same conversation";
            else if (done != null && now - done < REPLY_GAP_MS) why = "cooldown " + (now - done) + " ms";
        }
        if (why != null) {
            android.util.Log.i("RezossPromptFit", "reply skipped (" + why + ") for " + app + (keyboard ? " keyboard" : ""));
            return "{\"type\":\"error\",\"content\":\"rezoss: reply skipped\"}";
        }
        replyStart = now; replyLastKey = key; replyLastAt = now;
        android.util.Log.i("RezossPromptFit", "reply run for " + app + (keyboard ? " keyboard" : ""));
        return json;
    }

    /**
     * Samsung Keyboard writes its "Suggested replies" switch to
     * Settings.Global suggestion_responses. Only an explicit 0 means off: the
     * key does not exist until the switch is first used.
     */
    static boolean repliesOff() {
        try {
            android.content.Context c = (android.content.Context) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication").invoke(null);
            return c != null && android.provider.Settings.Global.getInt(c.getContentResolver(), "suggestion_responses", 1) == 0;
        } catch (Throwable t) {
            return false;
        }
    }

    static String prop(String name) {
        try {
            return (String) Class.forName("android.os.SystemProperties")
                    .getMethod("get", String.class).invoke(null, name);
        } catch (Throwable t) {
            return null;
        }
    }

    static synchronized void replyDone(Object request) {
        long now = android.os.SystemClock.elapsedRealtime();
        if (replyStart > 0) android.util.Log.i("RezossPromptFit", "reply done in " + (now - replyStart) + " ms");
        replyStart = 0;
        try {
            Object app = call(request, "getRequestedApp");
            if (app != null) REPLY_DONE.put(app.toString(), now);
        } catch (Throwable ignored) {
        }
    }

    static String replyRequest(String json) {
        try {
            int k = json.indexOf("\"content\"");
            if (k < 0) return json;
            int q = json.indexOf('"', json.indexOf(':', k + 9));
            int[] end = new int[1];
            String content = readString(json, q, end);
            int a = content.indexOf("[{<(Input)>}]"), b = content.indexOf("[{<(Reply)>}]");
            if (a < 0) return json;
            String input = content.substring(a + 13, b > a ? b : content.length());
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile("\"speaker\"\\s*:\\s*\"([^\"]*)\"\\s*,\\s*\"text\"\\s*:\\s*\"((?:[^\"\\\\]|\\\\.)*)\"")
                    .matcher(input);
            List<String> lines = new ArrayList<String>();
            while (m.find()) {
                String t = m.group(2).replace("\\\"", "\"").replace("\\n", " ").trim();
                if (t.isEmpty()) continue;
                lines.add(("sender".equals(m.group(1)) ? "Others: " : "Me: ") + t);
            }
            if (lines.isEmpty()) return json;
            while (lines.size() > 3) lines.remove(0);
            String conv = join(lines);
            String lang = "ko";
            java.util.regex.Matcher l = java.util.regex.Pattern.compile("\"lang\"\\s*:\\s*\"([a-z]{2})").matcher(json);
            if (l.find()) lang = l.group(1);
            if (REPLY_PENDING.size() > 16) REPLY_PENDING.clear();
            REPLY_PENDING.put(conv, lang);
            String app = "com.samsung.android.aioskernelservice";
            java.util.regex.Matcher r = java.util.regex.Pattern.compile("\"requestedApp\"\\s*:\\s*\"([^\"]+)\"").matcher(json);
            if (r.find()) app = r.group(1);
            String out = "{\"content\":" + quote(conv) + ",\"promptParam\":{\"target_language\":\"" + lang
                    + "\"},\"requestedApp\":\"" + app + "\",\"type\":\"reply_config\"}";
            android.util.Log.i("RezossPromptFit", "AI reply generic -> reply_config (" + lang + ", " + lines.size() + " lines)");
            return out;
        } catch (Throwable t) {
            return json;
        }
    }

    static String replyJson(String out, String prompt) {
        if (prompt == null) return null;
        String lang = null;
        for (java.util.Map.Entry<String, String> e : REPLY_PENDING.entrySet()) {
            // keep the entry: the keyboard re-asks the same conversation (retry,
            // tone switch) and a removed key sent the raw text back, which the
            // keyboard reads as a single chip
            if (prompt.contains(e.getKey())) { lang = e.getValue(); break; }
        }
        if (lang == null) return null;
        List<String> got = new ArrayList<String>();
        for (String l : stripInvented(out, prompt).split("\n")) {
            String t = l.replaceAll("^\\s*(\\d+[.)]|[-*•]|(Me|User|나)\\s*:)\\s*", "").replaceAll("^[\"']|[\"']$", "").trim();
            // the CPU engine sends "reply\nscore" pairs like the stock n-best
            if (t.isEmpty() || t.length() > 60 || t.matches("-?\\d+(\\.\\d+)?")) continue;
            boolean dup = false;
            for (String g : got) if (similar(norm(g), norm(t)) || norm(g).equals(norm(t))) dup = true;
            if (!dup) got.add(t);
        }
        boolean ko = "ko".equals(lang);
        // fill missing slots with plain stock answers so the keyboard always has three chips
        String[] fb = ko ? new String[] {"지금은 좀 어려워요", "어떤 거요?", "좋아요!"}
                         : new String[] {"Sorry, I can't right now", "What do you mean?", "Sounds good!"};
        String pos = got.size() > 0 ? got.get(0) : fb[2];
        String neu = got.size() > 1 ? got.get(1) : fb[1];
        String neg = got.size() > 2 ? got.get(2) : fb[0];
        android.util.Log.i("RezossPromptFit", "AI reply candidates " + got.size() + " -> JSON: " + out.replace("\n", " | "));
        return "{\"negative\":" + quote(neg) + ",\"neutral\":" + quote(neu) + ",\"positive\":" + quote(pos) + "}";
    }

    // Lines that only say a sticker/photo was sent: nothing to summarize.
    private static final String[] PLACEHOLDERS = {"이모티콘을 보냈습니다.", "사진을 보냈습니다.",
            "동영상을 보냈습니다.", "파일을 보냈습니다.", "음성메시지를 보냈습니다.", "삭제된 메시지입니다."};

    /**
     * AiCore's action_point_summary "content" is itself JSON:
     * {"type":"group","conversation":"name: text\n..."}. Hand the model the
     * conversation lines instead of the escaped JSON, without sticker-only
     * lines (unless that is all there is).
     */
    static String unwrapContent(String json) {
        try {
            int k = json.indexOf("\"content\"");
            if (k < 0) return json;
            int q = json.indexOf('"', json.indexOf(':', k + 9));
            int[] end = new int[1];
            String content = readString(json, q, end);
            String c = content.trim();
            if (!c.startsWith("{")) return json;
            int ck = c.indexOf("\"conversation\"");
            if (ck < 0) return json;
            String conv = readString(c, c.indexOf('"', c.indexOf(':', ck + 14)), new int[1]);
            List<String> kept = new ArrayList<String>(), all = new ArrayList<String>();
            for (String line : conv.split("\n")) {
                String l = line.trim();
                if (l.isEmpty()) continue;
                all.add(l);
                boolean ph = false;
                for (String p : PLACEHOLDERS) if (l.endsWith(": " + p) || l.equals(p)) { ph = true; break; }
                if (!ph) kept.add(shortNick(l));
            }
            String text = join(kept.isEmpty() ? all : kept);
            List<String> named = new ArrayList<String>();
            for (String l : all) named.add(shortNick(l));
            String digest = groupDigest(named);
            if (digest != null) {
                // The model only gets a placeholder; fixSummary answers with the digest.
                String id = Long.toString(System.nanoTime(), 36);
                if (DIGESTS.size() > 32) { DIGESTS.clear(); DIGEST_RAW.clear(); }
                DIGESTS.put(id, digest);
                List<String[]> raw = LAST_RAW.get();
                if (raw != null) DIGEST_RAW.put(id, raw);
                text = DIGEST_MARK + id;
            }
            return json.substring(0, q) + quote(text) + json.substring(end[0]);
        } catch (Throwable t) {
            return json;
        }
    }

    // Group chats with three or more people: ss_llm_1b cannot keep track of
    // who said what there (it swaps speakers and invents topics), so they get
    // an extractive digest instead: each person's most substantial lines.
    private static final String DIGEST_MARK = "RZDIGEST:";
    private static final java.util.Map<String, String> DIGESTS =
            new java.util.concurrent.ConcurrentHashMap<String, String>();
    private static final java.util.Map<String, List<String[]>> DIGEST_RAW =
            new java.util.concurrent.ConcurrentHashMap<String, List<String[]>>();
    private static final ThreadLocal<List<String[]>> LAST_RAW = new ThreadLocal<List<String[]>>();
    private static final int DIGEST_SPEAKERS = 4, DIGEST_LINES = 1, DIGEST_CHARS = 22;

    static String takeDigest(String prompt) {
        int m = prompt.indexOf(DIGEST_MARK);
        if (m < 0) return null;
        int e = m + DIGEST_MARK.length();
        while (e < prompt.length() && Character.isLetterOrDigit(prompt.charAt(e))) e++;
        String id = prompt.substring(m + DIGEST_MARK.length(), e);
        String extractive = DIGESTS.remove(id);
        List<String[]> raw = DIGEST_RAW.remove(id);
        if (extractive == null || raw == null) return extractive;
        String two = speakerPass(raw, extractive);
        return two != null ? two : extractive;
    }

    /*
     * Second pass for group chats: summarize each of the busiest speakers on
     * their own (the model can't mix people up when it sees one at a time) by
     * running the engine again from here, with the prompt template of the
     * current request. A time budget keeps slow CPU devices from hitting the
     * caller's timeout: once it is spent, the rest keep their extractive line.
     */
    private static final long SPEAKER_BUDGET_MS = 5000;
    private static final int SPEAKER_MAX = 3;
    private static final int SPEAKER_CHARS = 44, NOTE_CHARS = 64;   // ~2 lines on the notification card
    private static volatile Object sEngine, sType, sLang;
    private static volatile String sTemplate;

    // Answers already given, so an unchanged notification or speaker costs nothing.
    private static final java.util.Map<String, String> DONE = java.util.Collections.synchronizedMap(
            new java.util.LinkedHashMap<String, String>(64, 0.75f, true) {
                @Override protected boolean removeEldestEntry(java.util.Map.Entry<String, String> e) { return size() > 64; }
            });
    private static final int SHORT_CHAT = 18;

    static void remember(String prompt, String out) {
        if (out != null && prompt != null && prompt.length() < 1500 && !out.trim().isEmpty()
                && prompt.indexOf(DIGEST_MARK) < 0) DONE.put(prompt, out);
    }

    /**
     * SLLM.inference() entry hook: an answer that needs no model run, or null.
     * - a group digest's placeholder prompt (its output was thrown away anyway),
     * - a prompt answered before,
     * - Korean notifications with a fixed layout (NotiRules),
     * - one short chat line, which no summary makes shorter.
     */
    public static String shortcut(String input, Object type) {
        try {
            if (input == null || type == null || !"summarize".equals(type.toString())) return null;
            if ("false".equals(prop("persist.rezoss.summary_shortcut"))) return null;
            if (input.indexOf(DIGEST_MARK) >= 0) return "-";
            String why = "cache", out = DONE.get(input);
            if (out == null && input.indexOf("요약한다") >= 0 && !isCallSummary(input) && input.indexOf(IN) >= 0) {
                String src = body(input).trim();
                out = NotiRules.apply(src); why = "rule";
                if (out == null && src.indexOf('\n') < 0 && oneSpeaker(src) != null
                        && src.length() - src.indexOf(": ") - 2 <= SHORT_CHAT) { out = src; why = "short"; }
            }
            if (out != null) android.util.Log.i("RezossPromptFit", "summary without model (" + why + ")");
            return out;
        } catch (Throwable t) {
            return null;
        }
    }

    /** SLLM.inference() entry hook: remember the engine and the digest prompt template. */
    public static void engine(Object engine, String input, Object type, Object lang) {
        try {
            if (input == null || input.indexOf(DIGEST_MARK) < 0) return;
            sEngine = engine; sType = type; sLang = lang;
            sTemplate = input.replaceAll(DIGEST_MARK + "[0-9a-z]+", "\u0000");
        } catch (Throwable ignored) {
        }
    }

    /**
     * Keep a summary to about two notification lines: drop trailing clauses
     * ("A했고, B했고, C했다" -> "A했고, B했다") until it fits, then end the
     * last kept clause properly.
     */
    static String squeeze(String t, int max) {
        t = t.trim();
        if (t.length() <= max) return t;
        String[] cl = t.split(",\\s+");
        StringBuilder b = new StringBuilder();
        for (String c : cl) {
            String next = b.length() == 0 ? c : b + ", " + c;
            if (next.length() > max && b.length() > 0) break;
            b.setLength(0); b.append(next);
            if (b.length() > max) break;
        }
        String r = b.toString().replaceAll("[.\\s]+$", "");
        // "...했고" / "...이고" / "...며" -> a finished sentence
        if (r.endsWith("했고")) r = r.substring(0, r.length() - 1) + "다";
        else if (r.endsWith("었고") || r.endsWith("았고") || r.endsWith("였고")) r = r.substring(0, r.length() - 1) + "다";
        else if (r.endsWith("고")) r = r.substring(0, r.length() - 1) + "다";
        else if (r.endsWith("며")) r = r.substring(0, r.length() - 1) + "다";
        if (r.length() > max + 12) {               // one clause still too long: cut at a space
            int sp = r.lastIndexOf(' ', max);
            if (sp > max / 2) r = r.substring(0, sp) + "…";
        }
        return r.endsWith("…") ? r : r + ".";
    }

    /** The 1B model shortens nicknames ("세틀리에" -> "세틀리가"); put the real one back. */
    static String fixName(String one, String name) {
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("^(\\S+?)(이|가|은|는|께서)\\s").matcher(one);
        if (!m.find() || m.group(1).equals(name) || name.isEmpty() || m.group(1).charAt(0) != name.charAt(0)) return one;
        char last = name.charAt(name.length() - 1);
        boolean jong = last >= 0xAC00 && last <= 0xD7A3 && (last - 0xAC00) % 28 != 0;
        String p = m.group(2);
        if (p.equals("이") || p.equals("가")) p = jong ? "이" : "가";
        else if (p.equals("은") || p.equals("는")) p = jong ? "은" : "는";
        return name + p + " " + one.substring(m.end());
    }

    static String speakerPass(List<String[]> raw, String extractive) {
        Object eng = sEngine, type = sType, lang = sLang;
        String tmpl = sTemplate;
        if (eng == null || type == null || lang == null || tmpl == null || tmpl.indexOf('\u0000') < 0) return null;
        java.util.Map<String, String> line = new java.util.LinkedHashMap<String, String>();
        for (String l : extractive.split("\n")) {
            int c = l.indexOf(": ");
            if (c > 0) line.put(l.substring(0, c), l);
        }
        try {
            java.lang.reflect.Method inf = eng.getClass().getMethod("inference", String.class,
                    ((Enum<?>) type).getDeclaringClass(), ((Enum<?>) lang).getDeclaringClass());
            long t0 = System.currentTimeMillis();
            int done = 0;
            for (String[] sp : raw) {
                if (done >= SPEAKER_MAX || System.currentTimeMillis() - t0 > SPEAKER_BUDGET_MS) break;
                StringBuilder in = new StringBuilder();
                for (int i = 1; i < sp.length; i++) in.append(sp[0]).append(": ").append(sp[i]).append('\n');
                String prompt = tmpl.replace("\u0000", in.toString().trim());
                // one short line reads best as it is, and leaves the time for the others
                if (sp.length == 2 && sp[1].length() <= SHORT_CHAT) continue;
                Object res = inf.invoke(eng, prompt, type, lang);
                String out = res == null ? null : (String) call(res, "getResponse");
                remember(prompt, out);
                if (out != null && misread(out, in.toString()) && sp.length > 2) {
                    // once more with the latest line alone, which is easier to read
                    in = new StringBuilder(sp[0]).append(": ").append(sp[sp.length - 1]);
                    prompt = tmpl.replace("\u0000", in.toString());
                    res = inf.invoke(eng, prompt, type, lang);
                    out = res == null ? null : (String) call(res, "getResponse");
                }
                if (out == null || out.trim().isEmpty() || misread(out, in.toString())) continue;   // keep their own words
                String one = direct(grounded(stripClaims(stripInvented(out, prompt), prompt).trim(), prompt));
                one = one.split("\n")[0].trim();
                if (one.isEmpty()) continue;
                one = squeeze(fixName(dropPlace(dropDates(one, prompt), prompt), sp[0]), SPEAKER_CHARS);
                line.put(sp[0], one.contains(sp[0]) ? one : sp[0] + ": " + one);
                done++;
            }
            android.util.Log.i("RezossPromptFit", "group digest: " + done + "/" + raw.size() + " speakers by model in "
                    + (System.currentTimeMillis() - t0) + " ms");
            if (done == 0) return null;
        } catch (Throwable t) {
            android.util.Log.w("RezossPromptFit", "group digest model pass failed: " + t);
            return null;
        }
        StringBuilder b = new StringBuilder();
        for (String v : line.values()) { if (b.length() > 0) b.append('\n'); b.append(v); }
        for (String l : extractive.split("\n")) if (l.startsWith("외 ")) b.append('\n').append(l);
        return b.toString();
    }

    private static boolean filler(String t) {
        String x = t.replaceAll("[ㄱ-ㅎㅏ-ㅣ.,!?~^ ]", "");
        if (x.length() < 2) return true;
        for (String p : PLACEHOLDERS) if (t.equals(p)) return true;
        return false;
    }

    static String groupDigest(List<String> lines) {
        LAST_RAW.remove();
        List<String> names = new ArrayList<String>();
        java.util.Map<String, List<String>> said = new java.util.HashMap<String, List<String>>();
        java.util.Map<String, Integer> count = new java.util.HashMap<String, Integer>();
        String last = null;
        for (String l : lines) {
            int c = l.indexOf(": ");
            String who, t;
            if (c > 0 && c <= 40) { who = l.substring(0, c).trim(); t = l.substring(c + 2).trim(); }
            else if (last != null) { who = last; t = l.trim(); }      // continuation of a message
            else continue;
            last = who;
            // open-chat bots (오픈채팅봇, 방장봇 ...) post rules, not conversation
            if (who.matches("(?i).*(봇|bot)")) continue;
            if (!said.containsKey(who)) { names.add(who); said.put(who, new ArrayList<String>()); count.put(who, 0); }
            count.put(who, count.get(who) + 1);
            if (t.startsWith("샵검색: ")) t = t.substring(5).trim() + " 공유";
            if (!filler(t)) said.get(who).add(t);
        }
        if (names.size() < 2) return null;   // two people get one line each too
        List<String> talkers = new ArrayList<String>();
        for (String n : names) if (!said.get(n).isEmpty()) talkers.add(n);
        if (talkers.isEmpty()) {
            return join3(names) + "이(가) 이모티콘과 웃음을 주고받았다.";
        }
        // the most active talkers, kept in order of appearance
        List<String> top = new ArrayList<String>(talkers);
        java.util.Collections.sort(top, (a, b) -> said.get(b).size() - said.get(a).size());
        top = top.subList(0, Math.min(DIGEST_SPEAKERS, top.size()));
        List<String[]> raw = new ArrayList<String[]>();
        for (String n : talkers) {
            if (!top.contains(n)) continue;
            List<String> msgs = said.get(n);
            List<String> recent = msgs.subList(Math.max(0, msgs.size() - 3), msgs.size());
            String[] sp = new String[recent.size() + 1];
            sp[0] = n;
            for (int i = 0; i < recent.size(); i++) {
                String m = recent.get(i);
                sp[i + 1] = m.length() > 80 ? m.substring(0, 80) : m;
            }
            raw.add(sp);
        }
        LAST_RAW.set(raw);
        StringBuilder b = new StringBuilder();
        for (String n : talkers) {
            if (!top.contains(n)) continue;
            List<String> msgs = new ArrayList<String>(said.get(n));
            List<String> best = new ArrayList<String>(msgs);
            java.util.Collections.sort(best, (x, y) -> y.length() - x.length());
            best = best.subList(0, Math.min(DIGEST_LINES, best.size()));
            StringBuilder l = new StringBuilder(n).append(": ");
            boolean first = true;
            for (String m : msgs) {                                   // original order
                if (!best.contains(m)) continue;
                if (!first) l.append(", ");
                m = m.replaceAll("[.。]+$", "");
                if (m.length() > DIGEST_CHARS) {
                    int cut = m.lastIndexOf(' ', DIGEST_CHARS);       // end on a word
                    m = m.substring(0, cut > DIGEST_CHARS / 2 ? cut : DIGEST_CHARS).replaceAll("[,\\s]+$", "") + "…";
                }
                l.append(m);
                first = false;
            }
            if (b.length() > 0) b.append('\n');
            b.append(l);
        }
        int rest = names.size() - top.size();
        if (rest > 0) b.append('\n').append("외 ").append(rest).append("명 대화");
        return b.toString();
    }

    private static String join3(List<String> n) {
        if (n.size() <= 3) return String.join(", ", n);
        return String.join(", ", n.subList(0, 3)) + " 외 " + (n.size() - 3) + "명";
    }

    /**
     * KakaoTalk nicknames carry "name/device/role" tags ("우덕잉/RTX5070/M5아패프로",
     * "M1 / 아이폰16프로, 13프로") that the 1B model mixes into what was said.
     * Keep the name before the first slash and drop a trailing "(...)".
     */
    static String shortNick(String line) {
        int c = line.indexOf(": ");
        if (c <= 0 || c > 40) return line;
        String nick = line.substring(0, c), rest = line.substring(c);
        // "name/device/role", "방장 | AI, 전기차 전도사", "Window | 18Pro"
        int sl = -1;
        for (char sep : new char[] {'/', '|'}) {
            int i = nick.indexOf(sep);
            if (i > 0 && (sl < 0 || i < sl)) sl = i;
        }
        if (sl > 0) nick = nick.substring(0, sl);
        nick = nick.replaceAll("\\s*\\([^)]*\\)\\s*$", "").trim();
        return nick.isEmpty() ? line : nick + rest;
    }

    // Decode the JSON string literal starting at the quote s[q]; end[0] = index after it.
    private static String readString(String s, int q, int[] end) {
        StringBuilder b = new StringBuilder();
        int i = q + 1;
        for (; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch == '"') break;
            if (ch != '\\') { b.append(ch); continue; }
            char e = s.charAt(++i);
            switch (e) {
                case 'n': b.append('\n'); break;
                case 'r': b.append('\r'); break;
                case 't': b.append('\t'); break;
                case 'b': b.append('\b'); break;
                case 'f': b.append('\f'); break;
                case 'u': b.append((char) Integer.parseInt(s.substring(i + 1, i + 5), 16)); i += 4; break;
                default: b.append(e);
            }
        }
        end[0] = i + 1;
        return b.toString();
    }

    private static String quote(String s) {
        StringBuilder b = new StringBuilder("\"");
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            switch (ch) {
                case '"': b.append("\\\""); break;
                case '\\': b.append("\\\\"); break;
                case '\n': b.append("\\n"); break;
                case '\r': b.append("\\r"); break;
                case '\t': b.append("\\t"); break;
                default:
                    if (ch < 0x20) b.append(String.format("\\u%04x", (int) ch));
                    else b.append(ch);
            }
        }
        return b.append('"').toString();
    }
}
