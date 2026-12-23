#!/usr/bin/env python3
# Copyright (c) 2026 Rezoss
# SPDX-License-Identifier: GPL-3.0-or-later
"""Preflight native slices in order on a disposable decode; publish patches only."""
import argparse,re,subprocess,tempfile,shutil,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parent
p=argparse.ArgumentParser();p.add_argument('kind',choices=['dressroom','aod','systemui','wallpaper']);p.add_argument('decoded',type=Path);p.add_argument('output',type=Path);p.add_argument('--implementation',action='store_true');a=p.parse_args()
if a.output.exists():raise SystemExit('Output exists; preserve it and choose a new directory')
a.output.mkdir(parents=True)
def resolve_heights_parser(decoded):
 """NativeClockRuntime.lockFont() reflects aod.qn1.Y(String); find its current name."""
 path=next(iter(decoded.glob('smali*/aod/qn1.smali')),None)
 found={}
 if path:
  for name,body in re.findall(r'^\.method [^\n]*static [^\n]*?([\w$-]+)\(Ljava/lang/String;\)Ljava/util/List;\n(.*?)^\.end method',path.read_text(),re.M|re.S):found[name]=body
 names=list(found)
 if len(names)>1:names=[n for n in names if 'Ljava/lang/Float;' in found[n]]
 if len(names)==1:
  print('AOD font heights parser: aod.qn1.'+names[0],flush=True);return names[0]
 print(f'WARNING: AOD font heights parser not resolved, candidates {list(found)}; custom lockscreen fonts will not follow on AOD',flush=True)
def check_references(root):
 """Report injected references to Samsung members that this AOD build lacks."""
 ref=re.compile(r'(L(?:aod|com/samsung)/[^;\s]+;)->([^\s:(]+)([:(]\S+)');files={'L'+p.relative_to(root).as_posix().split('/',1)[1][:-6]+';':p for p in root.glob('smali*/**/*.smali')}
 cache={};missing=set()
 def text(owner):
  if owner not in cache:cache[owner]=files[owner].read_text()
  return cache[owner]
 def exists(owner,member):
  while owner in files:
   body=text(owner)
   if re.search(r'^\.(?:field|method) (?:[^\n]* )?'+re.escape(member)+r'(?: = .*)?$',body,re.M):return True
   for parent in re.findall(r'^\.implements (\S+)$',body,re.M):
    if exists(parent,member):return True
   owner=re.search(r'^\.super (\S+)$',body,re.M)[1]
  return owner!='Ljava/lang/Object;'
 for path in root.glob('smali*/io/mesalabs/**/*.smali'):
  for owner,name,kind in ref.findall(path.read_text()):
   if not exists(owner,name+kind):missing.add(owner+'->'+name+kind)
 settings='Lcom/samsung/android/app/aodservice/common/provider/settingdata/LockClockSettingData;'
 for field in 'qrstuv':
  m=re.search(r'^\.field (?:[^\n]* )?'+field+r':(L[^;]+;)$',text(settings),re.M) if settings in files else None
  if not m or not exists(m[1],'c()Ljava/lang/Object;'):missing.add(settings+'->'+field+' (lockFont)')
 for item in sorted(missing):print('WARNING: AOD member missing at runtime: '+item,flush=True)
heights_parser=None
with tempfile.TemporaryDirectory(prefix='dressroom-full-preflight-') as temporary:
 trial=Path(temporary)/'decoded';shutil.copytree(a.decoded,trial)
 generators=[]
 if a.kind=='dressroom':
  generators+=[('0100-editor',[ROOT/'editor-runtime/generate.py',trial]),('0110-provider',[ROOT/'font-storage/generate-manifest-patch.py',trial/'AndroidManifest.xml'])]
 if a.kind in ('dressroom','aod','wallpaper'):
  generators+=[('0120-depth',[ROOT/'depth-wallpaper/generate.py','--kind',a.kind,'--decoded',trial,'--output'])]
 if a.kind=='aod':generators+=[('0130-clock',[ROOT/'clock-runtime/generate.py',trial])]
 if a.kind in ('dressroom','aod','systemui'):generators+=[('0140-widgets-extras',[ROOT/'widgets-extras/generate_patches.py',a.kind,trial])]
 for name,args in generators:
  patch=a.output/(name+'.patch')
  subprocess.run([sys.executable,*map(str,args),str(patch)],check=True)
  for extra in (['--dry-run'],[]):
   subprocess.run(['patch','--batch','--fuzz=0','-p1','-d',str(trial),'-i',str(patch),*extra],check=True,stdout=subprocess.DEVNULL)
  print('Strict ordered preflight passed: '+patch.name,flush=True)
 if a.kind=='aod':
  heights_parser=resolve_heights_parser(trial);check_references(trial)

if a.implementation:
 canonical=ROOT/'patches'/('0002-Wallpaper-runtime.patch' if a.kind=='wallpaper' else '0001-Native-runtime.patch')
 if not canonical.is_file():raise SystemExit('Native implementation patch missing')
 # A fresh contiguous DEX is required; Android loads classesN.dex in sequence.
 indices=sorted(1 if p.name=='smali' else int(p.name.removeprefix('smali_classes')) for p in a.decoded.glob('smali*') if p.is_dir())
 if indices!=list(range(1,max(indices)+1)):raise SystemExit('Non-contiguous DEX layout')
 for source in a.decoded.glob('smali*/dev/denver/dressroomadvanced/*.smali'):
  raise SystemExit('Native implementation already exists; use a clean target: '+str(source))
 dex='smali_classes'+str(max(indices)+1)
 content=canonical.read_text().replace('+++ b/smali_classes4/','+++ b/'+dex+'/')
 if heights_parser and heights_parser!='Y':
  content,n=re.subn(r'(\+    const-string v\d+, "aod\.qn1"\n(?:\+[^\n]*\n){1,8}?\+    const-string v\d+, ")Y(")',lambda m:m[1]+heights_parser+m[2],content)
  if n!=1:raise SystemExit('NativeClockRuntime.lockFont heights parser reference changed')
 implementation=a.output/'0190-implementation.patch';implementation.write_text(content)
 subprocess.run(['patch','--batch','--dry-run','--fuzz=0','-p1','-d',str(a.decoded),'-i',str(implementation)],check=True,stdout=subprocess.DEVNULL)
 callbacks=[p for p in sorted(a.output.glob('*.patch')) if p!=implementation]
 subprocess.run([sys.executable,str(ROOT/'validate-callbacks.py'),str(ROOT/'patches/public-callbacks.txt'),*map(str,callbacks)],check=True)
 print('Native implementation preflight passed in '+dex,flush=True)
