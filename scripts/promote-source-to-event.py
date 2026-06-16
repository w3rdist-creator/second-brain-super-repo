#!/usr/bin/env python3
from pathlib import Path
import re, sys, datetime
if len(sys.argv)<3: print('Usage: promote-source-to-event.py VAULT "Event Title"', file=sys.stderr); sys.exit(2)
vault=Path(sys.argv[1]).expanduser().resolve(); title=sys.argv[2]
slug=re.sub(r'[^A-Za-z0-9]+',' ',title).strip()
p=vault/'Knowledge/Deep Timeline/Events'/f'{slug}.md'
p.parent.mkdir(parents=True, exist_ok=True)
if not p.exists():
    p.write_text(f"# {title}\n\nStatus: source-candidate\nCreated: {datetime.date.today().isoformat()}\n\n## Date / range\n\nUnknown.\n\n## What happened\n\nPASTE HERE: concise event summary.\n\n## Mechanisms\n\n- [[Network Fragility]]\n\n## Source spine\n\n- PASTE HERE: source/citation.\n\n## Modern bridge\n\n- Market/product/personal/fiction relevance: TBD.\n\n## Caveats\n\n- Do not treat analogy as proof.\n", encoding='utf-8')
print(p)
