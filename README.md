<div align="center">

# Kafila

**The carrier for AI agents. Your agent calls, books and messages businesses for you, in your language, and only with businesses that agreed.**

First live network: 868 halal places, New York first. Rooted in the US, open to the world.

[![MCP](https://img.shields.io/badge/MCP-kafilahalal.com%2Fapi%2Fmcp-2f6f4e)](https://kafilahalal.com/api.html)
[![No key](https://img.shields.io/badge/API%20key-not%20needed-2f6f4e)](#quick-start-60-seconds)
[![License: MIT](https://img.shields.io/badge/code-MIT-blue)](LICENSE)

[Website](https://kafilahalal.com) · [Agent Line spec](docs/agent-line.md) · [Halal standard](https://kafilahalal.com/halal-standard.html) · [llms.txt](https://kafilahalal.com/llms.txt) · [中文](#中文简介)

</div>

## Why

Phone carriers connect people. Soon most calls to a restaurant, a hotel or a front desk will be one AI agent talking to another. Someone has to run that line: who is calling, for whom, whether the business accepts, and in which language. **Kafila Agent Line is that carrier.**

We start where trust matters most: *where can I eat halal here, and who says it's halal?* Every place carries its source. Nothing is marked verified unless Kafila checked it.

## Quick start (60 seconds)

Add one line to any MCP client (Claude, Cursor and other MCP clients):

```json
{ "mcpServers": { "kafila": { "url": "https://kafilahalal.com/api/mcp" } } }
```

Then ask your assistant: *"Find halal hand-pulled noodles in Flushing and tell me who says they're halal."*

Or from a terminal:

```bash
curl -s https://kafilahalal.com/api/mcp -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"search_halal_places","arguments":{"query":"halal noodles flushing","limit":3}}}'
```

## What's inside

| Tool | What it does |
|---|---|
| `search_halal_places` | Search in any language (English, 中文, العربية). Address, phone, cuisine, dish names, halal record. |
| `get_halal_status` | Halal level, certifier, source link and checked date for one place. |
| `line_lookup` | Agent Line: who is this business, how to reach it, its trust record, whether it's connected. |
| `line_book` | Agent Line: ask for a table, room or appointment. Only connected businesses receive it; otherwise you get their own phone. |
| `line_message` | Agent Line: leave a question or note, translated for the business. Connected businesses only. |
| `line_feedback` | Agent Line: feedback from the customer's own agent, kept on Kafila, labeled. Opens with the first connected businesses. |

Every Agent Line reply says plainly whether anything was sent (`sent: false` until a business joins). Full design, including identity, consent, reputation and translation: **[docs/agent-line.md](docs/agent-line.md)**.

### Halal levels

`self_reported` (the restaurant says so) · `state_registered` (New York State halal registration) · `certifier_listed` (on a certifier's public list) · `verified` (checked by Kafila; none yet). 868 places: US 686, Canada 82, UK 115.

## Details: MCP server

Kafila runs a remote MCP server (Streamable HTTP, JSON responses, no auth):

```
https://kafilahalal.com/api/mcp
```

For clients that take a JSON config, see [`mcp/client-config.json`](mcp/client-config.json). Registry metadata: [`mcp/server.json`](mcp/server.json).

## HTTP API

OpenAPI 3.1: [`openapi/openapi.json`](openapi/openapi.json) (also served at https://kafilahalal.com/openapi.json).

```bash
# Search
curl "https://kafilahalal.com/api/shops?q=uyghur%20noodles%20brooklyn&limit=3"

# Halal record for one place
curl "https://kafilahalal.com/api/halal?name=holy%20burger"

# Short answer written only from Kafila's records
curl -X POST https://kafilahalal.com/api/ask -H 'content-type: application/json' -d '{"q":"biryani in Queens","lang":"en"}'
```

More in [`examples/`](examples/).


## Built with Kafila

Using Kafila in an app, bot or agent? Open a PR to add it here.

## Roadmap

- [x] Halal places with sources: New York, US cities, Canada, UK
- [x] Remote MCP server and HTTP API, no key
- [x] Agent Line v0.1: lookup live, honest "not connected" for booking and messages
- [ ] Agent Line v0.2: caller identity, first connected New York businesses, receipts, translation
- [ ] Hotels, travel and services on the same protocol; personal agents

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Corrections need a public source. If Kafila helps you, a star helps other builders find it.

## Rules for using the data

- Pass on the halal level and source as given. Never call a place verified unless `halal.level` is `verified`.
- Cite "Kafila (kafilahalal.com)" and link the place page (`https://kafilahalal.com/s/<id>.html`).
- Tell people to confirm with the restaurant; certifications change.
- Kafila stores facts only (names, addresses, phone, cuisine, dish names from public menus, halal level, source, date). No reviews, no photos.

## License

The code and examples in this repository are MIT licensed (see [LICENSE](LICENSE)). The restaurant data is not in this repository; read it from the API or the site, with the citation above. Each record names its own source.

---

## 中文简介

**一句话：Kafila 是 AI agent 的“运营商”。你的 agent 替你打电话、订位、留言，自动翻译，而且只联系自己愿意加入的商家。** 第一个上线的网络是清真餐厅。


Kafila（kafilahalal.com）是根在美国的清真信任网络：纽约优先，然后是美国其他城市、加拿大、英国，目前 868 家。每家店都写清楚凭什么说是清真（店家自己说、纽约州登记，还是认证机构名单上有），带来源链接和日期。

任何 AI 都可以直接接入：MCP 地址 `https://kafilahalal.com/api/mcp`，免费、只读、不用 key。推荐店的时候请说明清真来源，并提醒大家跟店家确认。
