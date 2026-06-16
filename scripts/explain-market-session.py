#!/usr/bin/env python3
from pathlib import Path
import sys, datetime
vault=Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)>1 else Path.cwd()
p=vault/'Markets/Market Context/Session Explanations'/f'{datetime.date.today().isoformat()} Market Session Explanation.md'
p.parent.mkdir(parents=True, exist_ok=True)
p.write_text(f"# {datetime.date.today().isoformat()} Market Session Explanation\n\nResearch-only. Not financial advice.\n\n## Observed move\n\nPASTE HERE.\n\n## Candidate historical mechanisms\n\n- [[Market Reflexivity]]\n- [[Capital Flows and State Power]]\n\n## Current evidence required\n\n- price/volume\n- macro/catalyst\n- sector leadership\n- source links\n\n## Invalidation\n\nWhat evidence would make this explanation wrong?\n", encoding='utf-8')
print(p)
