"""Refresh the offline code reader from local C# and verified listings."""
from check import data, root, read
import json
records = data()
payload = json.dumps(records, ensure_ascii=False, separators=(',',':')).replace('<','\\u003c')
(root/'Read.html').write_text(read('Tools/reader.template').replace('/* METHODS */',payload),encoding='utf8')
