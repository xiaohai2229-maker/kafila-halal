#!/bin/sh
# Kafila examples: read-only, no key.
B=https://kafilahalal.com
curl -s "$B/api/shops?q=certified%20New%20York&limit=3"
curl -s "$B/api/halal?name=holy%20burger"
curl -s -X POST "$B/api/ask" -H 'content-type: application/json' -d '{"q":"皇后区 印巴菜 biryani","lang":"zh"}'
# MCP over plain HTTP
curl -s -X POST "$B/api/mcp" -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"search_halal_places","arguments":{"query":"plov brooklyn","limit":3}}}'
