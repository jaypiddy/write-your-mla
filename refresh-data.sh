#!/bin/sh
# Re-downloads the saved MLA list (mla-data.js) from the Legislative Assembly of BC's public data service.
# The app also checks for a fresh list on every page load; this file is the fallback if that check fails.
set -e
cd "$(dirname "$0")"
QUERY='{ allConstituencies(orderBy:NAME_ASC,condition:{active:true}){ nodes{ id name communities:communitiesByConstituencyId{nodes{title}} offices:constituencyOfficesByConstituencyId(condition:{active:true}){nodes{address city postalcode email phoneNumber tollFreePhone}} reps:memberParliamentsByConstituencyId(condition:{active:true},filter:{parliamentByParliamentId:{endDate:{isNull:true}}}){nodes{ isHonourable party:partyByPartyId{name} member:memberByMemberId{firstName lastName legislativeEmail} roles:memberRolesByMemberParliamentId(condition:{active:true}){nodes{roleByRoleId{title}}} }} } } }'
TMP=$(mktemp)
curl -fsS -H 'Content-Type: application/json' --data "{\"query\":\"$QUERY\"}" https://api.lims.leg.bc.ca/graphql > "$TMP"
python3 - "$TMP" <<'PY'
import json, sys, datetime
raw = json.load(open(sys.argv[1]))
nodes = raw["data"]["allConstituencies"]["nodes"]
assert len(nodes) > 50, "unexpectedly short list; keeping the old file"
out = {"fetched": datetime.date.today().isoformat(), "data": raw["data"]}
js = json.dumps(out, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
open("mla-data.js", "w", encoding="utf-8").write("window.MLA_SNAPSHOT=" + js + ";\n")
print(f"Saved {len(nodes)} constituencies to mla-data.js")
PY
rm -f "$TMP"
