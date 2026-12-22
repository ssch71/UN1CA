package com.samsung.android.offline.languagemodel.rezoss;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Notifications with a fixed layout, summarized without the model: nothing to
 * wait for and nothing to make up. Every rule needs its whole layout; anything
 * unexpected returns null and goes to the model.
 *
 * Author: ssch71
 */
final class NotiRules {
    private NotiRules() {}

    private static final Pattern CODE = Pattern.compile("인증\\s?(?:번호|코드)(?:는|은|:)?[^0-9]{0,12}(?<![\\d,])(\\d{4,8})(?![\\d,])");
    private static final Pattern CODE_FIRST = Pattern.compile("(?<![\\d,])(\\d{4,8})(?![\\d,])[^0-9]{0,6}인증\\s?(?:번호|코드)");
    private static final Pattern TAG = Pattern.compile("\\[([^\\]\\d]{2,14})\\]");
    private static final Pattern WON = Pattern.compile("(?<![\\d,])(\\d{1,3}(?:,\\d{3})+|\\d+)원");
    private static final Pattern CARD = Pattern.compile("([가-힣A-Z]{2,8}카드)");
    private static final Pattern PAID_AT = Pattern.compile("\\d{1,2}:\\d{2}\\s+(\\S.{0,24}?)\\s+(?:\\d{1,3}(?:,\\d{3})+|\\d+)원");
    private static final Pattern PAID = Pattern.compile("^(\\S.{0,24}?)\\s+(?:\\d{1,3}(?:,\\d{3})+|\\d+)원\\s*(?:결제|승인|사용)");
    private static final Pattern MOVE = Pattern.compile("^([\\d,]+)원 (입금|출금)\\n(.{1,20}?)\\s*(?:→|->)\\s*(.{1,24})$");
    private static final Pattern PARCEL = Pattern.compile("(CJ대한통운|한진택배|롯데택배|우체국택배|로젠택배|쿠팡)");
    private static final Pattern WINDOW = Pattern.compile("(\\d{1,2}(?::\\d{2})?시?\\s?[~\\-]\\s?\\d{1,2}(?::\\d{2}|시))");
    private static final Pattern RUN = Pattern.compile("^GitHub[\\n:]\\s*Run (succeeded|failed|cancelled)\\n(\\S+/\\S+)\\n(.+?) - \\S+(?: \\([0-9a-f]+\\))?$");
    private static final Pattern FILE = Pattern.compile("^([^\\n]{1,60}\\.[A-Za-z0-9]{2,5})\\n(?:파일 )?다운로드(?:가)? ?완료.*$");
    private static final Pattern TWEET = Pattern.compile("(?<![A-Za-z0-9_])([A-Za-z][A-Za-z0-9_]{2,29}) ?님이 새 (트윗|게시물)을 (?:게시|올렸|작성)");

    static String apply(String src) {
        String s = src.trim();
        if (s.length() < 6 || s.length() > 260 || s.split("\n").length > 7) return null;
        String one = s.replaceAll("\\s*\\n\\s*", " ");
        Matcher m;

        if ((m = RUN.matcher(s)).find()) {
            String st = m.group(1);
            return m.group(2) + "의 " + m.group(3) + " 실행이 "
                    + (st.equals("succeeded") ? "성공했다." : st.equals("failed") ? "실패했다." : "취소됐다.");
        }
        if ((m = FILE.matcher(s)).find()) return m.group(1).trim() + " 다운로드가 끝났다.";
        if ((m = TWEET.matcher(one)).find()) {
            String who = m.group(1), what = m.group(2);
            return m.find() ? null : who + (consonant(who) ? "이" : "가") + " 새 " + what + "을 올렸다.";
        }
        if ((m = CODE.matcher(one)).find() || (m = CODE_FIRST.matcher(one)).find()) {
            String code = m.group(1), who = "";
            Matcher t = TAG.matcher(one);
            while (t.find()) if (!t.group(1).matches(".*(발신|인증).*")) { who = t.group(1).trim() + " "; break; }
            return who + "인증번호는 " + code + (consonant(code) ? "이다." : "다.");
        }
        if ((m = MOVE.matcher(s)).find()) {
            return "입금".equals(m.group(2)) ? m.group(3) + "에게서 " + m.group(1) + "원이 입금됐다."
                    : m.group(4) + "에게 " + m.group(1) + "원을 보냈다.";
        }
        m = CARD.matcher(one);
        if (m.find() && one.matches(".*(승인|결제|사용).*") && !one.matches(".*(거절|실패|한도|광고|예정|청구|혜택|할인|명세).*")) {
            String card = m.group(1), t = one.replaceAll("(누적|잔액|잔여|총)[^원]*원", " ");
            Matcher w = WON.matcher(t);
            if (!w.find()) return null;
            String won = w.group(1);
            if (w.find()) return null;                       // two amounts: which one was paid?
            String shop = null;
            Matcher p = PAID_AT.matcher(t);
            if (p.find()) shop = p.group(1);
            else {
                int nl = s.indexOf('\n');
                p = PAID.matcher(nl < 0 ? "" : s.substring(nl + 1).replace('\n', ' ').trim());
                if (p.find()) shop = p.group(1);
            }
            if (shop == null || shop.contains(card) || shop.matches(".*(승인|결제|일시불|님).*")) return null;
            return one.contains("취소") ? shop + " " + won + "원 " + card + " 결제가 취소됐다."
                    : shop + "에서 " + card + (consonant(card) ? "으로 " : "로 ") + won + "원이 결제됐다.";
        }
        m = PARCEL.matcher(one);
        if (m.find() && !one.matches(".*(지연|반송|취소|불명|분실|오류|반품|파손|실패|광고).*")) {
            String co = m.group(1);
            boolean out = one.matches(".*(배송|배달)\\s?출발.*"), done = one.matches(".*(배송|배달)\\s?(이\\s?)?완료.*");
            if (out == done) return null;
            if (done) return co + (one.matches(".*문\\s?앞.*") ? " 물건이 문 앞에 배송됐다." : " 물건이 배송됐다.");
            Matcher w = WINDOW.matcher(one);
            return co + (w.find() ? " 물건이 " + w.group(1).replaceAll("\\s", "") + "에 도착할 예정이다." : " 물건이 배송을 시작했다.");
        }
        return null;
    }

    /** Does the last sound end in a consonant (이/을/은) as Koreans read it? */
    static boolean consonant(String w) {
        char c = w.charAt(w.length() - 1);
        if (c >= '가' && c <= '힣') return (c - '가') % 28 != 0;
        return "013678lmnrLMNR".indexOf(c) >= 0;
    }
}
