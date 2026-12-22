"""Search Kafila's halal index and print each place with its halal source. Standard library only."""
import json, sys, urllib.parse, urllib.request

q = " ".join(sys.argv[1:]) or "halal food Queens"
url = "https://kafilahalal.com/api/shops?" + urllib.parse.urlencode({"q": q, "limit": 5})
with urllib.request.urlopen(url, timeout=20) as r:
    data = json.load(r)
for p in data["results"]:
    h = p.get("halal", {})
    print(f"{p['name']} — {p['address']}")
    print(f"  halal: {h.get('level')} {('· ' + h['certifier']) if h.get('certifier') else ''} · source {h.get('source_url', '')} ({h.get('checked', '')})")
    print(f"  {p['page']}")
