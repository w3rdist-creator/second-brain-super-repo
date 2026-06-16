#!/usr/bin/env python3
from pathlib import Path
import sys, json, datetime
vault=Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)>1 else Path.cwd()
out=vault/'Markets/Market Context/market_context_sidecar.json'
out.parent.mkdir(parents=True, exist_ok=True)
files=[str(p.relative_to(vault)) for p in (vault/'Markets').rglob('*') if p.is_file()] if (vault/'Markets').exists() else []
out.write_text(json.dumps({'generated_at':datetime.datetime.utcnow().isoformat()+'Z','file_count':len(files),'files':files[:200]}, indent=2), encoding='utf-8')
print(out)
