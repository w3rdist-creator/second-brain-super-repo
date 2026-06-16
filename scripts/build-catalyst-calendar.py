#!/usr/bin/env python3
from pathlib import Path
import csv, sys
vault=Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)>1 else Path.cwd()
p=vault/'Markets/Catalyst Calendar/market_catalyst_calendar.csv'
p.parent.mkdir(parents=True, exist_ok=True)
if not p.exists():
    with p.open('w', newline='', encoding='utf-8') as f:
        csv.writer(f, lineterminator='\n').writerow(['event_id','event_date','event_type','event_name','source_url','verification_status','market_relevance','notes'])
print(p)
