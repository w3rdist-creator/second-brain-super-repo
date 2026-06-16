#!/usr/bin/env python3
from pathlib import Path
import sys
if len(sys.argv) < 2: print('Usage: deep-timeline-context-query.py [VAULT] query', file=sys.stderr); sys.exit(2)
if len(sys.argv) > 2: vault=Path(sys.argv[1]).expanduser().resolve(); query=sys.argv[2].lower()
else: vault=Path.cwd(); query=sys.argv[1].lower()
root=vault/'Knowledge/Deep Timeline'
if not root.exists(): print('Deep Timeline not installed', file=sys.stderr); sys.exit(1)
for p in root.rglob('*.md'):
    txt=p.read_text(errors='ignore')
    if query in txt.lower() or query in p.stem.lower(): print(p.relative_to(vault))
