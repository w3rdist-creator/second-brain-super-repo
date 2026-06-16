#!/usr/bin/env python3
from pathlib import Path
import sys, json, datetime
vault=Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)>1 else Path.cwd()
out=Path.home()/'.second-brain-super-repo/market-sidecar-summary.json'
out.parent.mkdir(parents=True, exist_ok=True)
out.write_text(json.dumps({'generated_at':datetime.datetime.utcnow().isoformat()+'Z','vault':str(vault),'note':'Install duckdb and extend this script for real sidecar tables.'}, indent=2), encoding='utf-8')
print(out)
