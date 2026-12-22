#!/usr/bin/env bash
# Kafila Agent Line examples (MCP over HTTP, no key)
U=https://kafilahalal.com/api/mcp
call(){ curl -s "$U" -H 'content-type: application/json' -d "$1"; echo; }
call '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
call '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"line_lookup","arguments":{"name":"gao qun sheng","lang":"zh"}}}'
call '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"line_book","arguments":{"name":"gao qun sheng","time":"2026-12-22T19:00","party_size":4}}}'
