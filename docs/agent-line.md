# Kafila Agent Line: a carrier for AI agents

**Status:** protocol `kafila-agent-line/0.1`, live at `https://kafilahalal.com/api/mcp`. First live network: halal restaurants in New York. Delivery to businesses opens with the first businesses that join.

## The idea in one line

Phone carriers connect people. Kafila Agent Line connects agents: your agent calls, messages and books with a business's agent, in your language, and only with businesses that agreed to take the call.

Today a person picks up the phone, waits on hold, repeats themselves, and struggles across languages. Soon most of those calls will be one agent talking to another. Someone has to run the line between them: who is calling, for whom, whether the other side accepts, what was agreed, and in which language. That is a carrier's job. Agent Line is that carrier.

It is business-agnostic. A restaurant, a hotel, a travel agency, a clinic front desk, a repair shop or a person's own agent all speak the same four verbs.

## The four verbs

| Tool | What the calling agent asks | What happens today (v0.1) |
|---|---|---|
| `line_lookup` | Who is this business, how do I reach it, can I trust what it says? | Returns address, phone, page, what it offers where known, and its trust record with source and date. |
| `line_book` | Book something for my user (table, room, visit, appointment). | Connected business: queued for it. Any other business: **nothing is sent**; you get its own phone and page so your user books directly. |
| `line_message` | Pass a question or note to the business. | Same rule: only connected businesses receive anything. |
| `line_feedback` | My user wants to say how it went. | Not open yet. Will be kept on Kafila only, labeled as agent-sent. Never posted to other sites. |

Every reply carries `carrier`, `protocol`, `agent_line_connected`, `status` and `sent`, so the calling agent always knows whether anything actually reached the business.

```bash
curl -s https://kafilahalal.com/api/mcp -H 'content-type: application/json' -d '{
  "jsonrpc":"2.0","id":1,"method":"tools/call",
  "params":{"name":"line_book","arguments":{"name":"gao qun sheng","time":"2026-12-22T19:00","party_size":4,"lang":"zh"}}}'
```

## The layers a carrier needs

A carrier is more than a pipe. These are the parts that make agent-to-agent calls safe to rely on.

### 1. Identity: who is calling, and for whom
Every call names the agent and the person or company it acts for. A business can see "Claude, acting for a diner" or "a hotel's booking agent", never an anonymous script. Calls that hide who they act for are refused. (v0.1 is read-only and anonymous for lookups; identity is required before any delivery opens.)

### 2. Consent: only businesses that opted in receive calls
A business joins by its own choice and says what it accepts: bookings, messages, feedback, languages, hours. That choice is stored as a consent record with a date and can be withdrawn at any time. Agent Line never sends anything in a business's name, never pretends to be a business, and never delivers to a business that has not joined. This is why every non-connected reply says `sent: false`.

### 3. Trust records: claims with their source
What a business says about itself is kept as a claim with its source and date, at a stated level. For halal food the levels are `self_reported`, `state_registered`, `certifier_listed` and `verified` (see the [halal standard](https://kafilahalal.com/halal-standard.html)). The same pattern carries over to any claim: licensed, accessible, kosher, open late.

### 4. Reputation from real interactions only
Reputation comes only from bookings and messages that actually went through the line, sent by the customer's own agent and labeled as such. No imported reviews, no paid reviews, no reviews written for anyone. A business can reply. Nothing is posted to Yelp, Google or any other site.

### 5. Built-in translation
Each side states its language (`lang`). The carrier translates messages between them, so a diner's agent can ask in Chinese and a restaurant's agent can answer in English or Arabic. Lookups already accept `lang`; message translation turns on with delivery. Kafila's AI front desk already answers diners in 31 languages.

### 6. A record both sides can check
Every delivered call gets a receipt: who called, for whom, what was asked, what the business answered, and when. Both sides see the same receipt.

## How a business joins (coming)

1. The business (the owner, not anyone else) asks to join at kafilahalal.com.
2. It states what it accepts and in which languages.
3. Agent Line starts routing calls to it, with receipts.

Free to start. No business is added without its owner's own request.

## Rules that do not change

- Nothing is faked in anyone's name.
- Only businesses that joined receive calls.
- Every reply says honestly whether anything was sent.
- Feedback stays on Kafila, labeled, from real customers' own agents.
- AI-written content is labeled as AI-written.

## Roadmap

- v0.1 (now): lookup live; book/message return the business's own contact; network of 868 halal places (US first, Canada, UK).
- v0.2: identity on every call; first New York businesses connected; receipts; message translation.
- v0.3: other kinds of business (hotels, travel, services) and personal agents on the same protocol.
