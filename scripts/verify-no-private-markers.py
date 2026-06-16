#!/usr/bin/env python3
from pathlib import Path
import re, sys
root=Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)>1 else Path('.').resolve()
patterns=[re.compile(r'/Users/w3rd'), re.compile(r'DISCORD_TOKEN', re.I), re.compile(r'OPENAI_API_KEY', re.I), re.compile(r'ANTHROPIC_API_KEY', re.I), re.compile(r'sk-[A-Za-z0-9]{20,}'), re.compile(r'ghp_[A-Za-z0-9]{20,}')]
hits=[]
for p in root.rglob('*'):
    if p.is_dir() or '.git' in p.parts or p.name == 'verify-no-private-markers.py': continue
    if p.suffix.lower() not in {'.md','.txt','.csv','.json','.yaml','.yml','.sh','.py'}: continue
    txt=p.read_text(encoding='utf-8', errors='ignore')
    for pat in patterns:
        if pat.search(txt): hits.append((str(p.relative_to(root)), pat.pattern)); break
if hits:
    print('Potential private/secret markers:')
    for h in hits[:100]: print('-', h)
    sys.exit(1)
print('Private marker scan passed')
