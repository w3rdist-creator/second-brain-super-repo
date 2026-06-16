#!/usr/bin/env python3
from pathlib import Path
import re, sys
root=Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)>1 else None
if not root or not root.exists(): print('vault path missing', file=sys.stderr); sys.exit(2)
notes=[p for p in root.rglob('*.md') if '.git' not in p.parts]
stems={p.stem for p in notes}
missing=[]
for p in notes:
    txt=p.read_text(encoding='utf-8', errors='ignore')
    for raw in re.findall(r'\[\[([^\]]+)\]\]', txt):
        target=raw.split('|',1)[0].split('#',1)[0].strip()
        if not target or target.startswith(('http://','https://')): continue
        if '/' in target:
            cand=(root/(target+'.md')) if not target.endswith('.md') else (root/target)
            if not cand.exists(): missing.append((str(p.relative_to(root)), raw))
        elif target not in stems:
            missing.append((str(p.relative_to(root)), raw))
if missing:
    print('Missing wikilinks:')
    for f,l in missing[:100]: print(f'- {f}: [[{l}]]')
    print(f'total={len(missing)}'); sys.exit(1)
print(f'Wikilink check passed: {len(notes)} markdown files')
