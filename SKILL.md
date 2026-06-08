---
name: pp-trackhs
description: "Printing Press CLI for Trackhs. CLI for trackhs"
author: "DigiGrowthAgency"
license: "Apache-2.0"
argument-hint: "<command> [args] | install cli|mcp"
allowed-tools: "Read Bash"
metadata:
  openclaw:
    requires:
      bins:
        - trackhs-pp-cli
---

# Trackhs — Printing Press CLI

## Prerequisites: Install the CLI

This skill drives the `trackhs-pp-cli` binary. **You must verify the CLI is installed before invoking any command from this skill.** If it is missing, install it first:

1. Install via the Printing Press installer. It defaults binaries to `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows:
   ```bash
   npx -y @mvanhorn/printing-press-library install trackhs --cli-only
   ```
2. Verify: `trackhs-pp-cli --version`
3. Ensure the reported install directory is on `$PATH` for the agent/runtime that will invoke this skill.

If the `npx` install fails before this CLI has a public-library category, install Node or use the category-specific Go fallback after publish.

If `--version` reports "command not found" after install, the runtime cannot see the binary directory on `$PATH`. Do not proceed with skill commands until verification succeeds.

CLI for trackhs

## Command Reference

**accounting** — Operations on accounting

- `trackhs-pp-cli accounting get-transaction` — Get an accounting transaction by ID
- `trackhs-pp-cli accounting list-accounts` — List accounting accounts
- `trackhs-pp-cli accounting list-transactions` — List accounting transactions

**amenities** — Operations on amenities

- `trackhs-pp-cli amenities create` — Create an amenity
- `trackhs-pp-cli amenities get` — Get an amenity by ID
- `trackhs-pp-cli amenities list` — List all amenities

**booking_fees** — Operations on booking fees

- `trackhs-pp-cli booking-fees create` — Create a booking fee
- `trackhs-pp-cli booking-fees get` — Get a booking fee by ID
- `trackhs-pp-cli booking-fees list` — List all booking fees

**channels** — Operations on channels

- `trackhs-pp-cli channels get` — Get a channel by ID
- `trackhs-pp-cli channels list` — List all channels

**charges** — Operations on charges

- `trackhs-pp-cli charges create` — Create a charge
- `trackhs-pp-cli charges get` — Get a charge by ID
- `trackhs-pp-cli charges list` — List all charges

**checks** — Operations on checks

- `trackhs-pp-cli checks create` — Create a check
- `trackhs-pp-cli checks get` — Get a check by ID
- `trackhs-pp-cli checks list` — List all checks

**crm** — Operations on CRM contacts

- `trackhs-pp-cli crm create-contact` — Create a CRM contact
- `trackhs-pp-cli crm get-contact` — Get a CRM contact by ID
- `trackhs-pp-cli crm list-contacts` — List CRM contacts
- `trackhs-pp-cli crm update-contact` — Update a CRM contact

**date_groups** — Operations on date groups

- `trackhs-pp-cli date-groups create` — Create a date group
- `trackhs-pp-cli date-groups get` — Get a date group by ID
- `trackhs-pp-cli date-groups list` — List all date groups

**deposits** — Operations on deposits

- `trackhs-pp-cli deposits create` — Create a deposit
- `trackhs-pp-cli deposits get` — Get a deposit by ID
- `trackhs-pp-cli deposits list` — List all deposits

**documents** — Operations on documents

- `trackhs-pp-cli documents create` — Create a document
- `trackhs-pp-cli documents get` — Get a document by ID
- `trackhs-pp-cli documents list` — List all documents

**folios** — Operations on folios

- `trackhs-pp-cli folios create` — Create a folio
- `trackhs-pp-cli folios get` — Get a folio by ID
- `trackhs-pp-cli folios list` — List all folios

**groups** — Operations on groups (beta)

- `trackhs-pp-cli groups create` — Create a group
- `trackhs-pp-cli groups get` — Get a group by ID
- `trackhs-pp-cli groups list` — List all groups

**guest_communications** — Operations on guest communications

- `trackhs-pp-cli guest-communications create` — Send a guest communication
- `trackhs-pp-cli guest-communications get` — Get a guest communication by ID
- `trackhs-pp-cli guest-communications list` — List all guest communications

**housekeeping** — Operations on housekeeping

- `trackhs-pp-cli housekeeping create-task` — Create a housekeeping task
- `trackhs-pp-cli housekeeping get-task` — Get a housekeeping task by ID
- `trackhs-pp-cli housekeeping list-tasks` — List housekeeping tasks
- `trackhs-pp-cli housekeeping update-task` — Update a housekeeping task

**maintenance** — Operations on maintenance

- `trackhs-pp-cli maintenance create-work-order` — Create a work order
- `trackhs-pp-cli maintenance get-work-order` — Get a work order by ID
- `trackhs-pp-cli maintenance list-work-orders` — List maintenance work orders
- `trackhs-pp-cli maintenance update-work-order` — Update a work order

**node_types** — Operations on node types

- `trackhs-pp-cli node-types get` — Get a node type by ID
- `trackhs-pp-cli node-types list` — List all node types

**nodes** — Operations on nodes (properties/units)

- `trackhs-pp-cli nodes create` — Create a new node
- `trackhs-pp-cli nodes get` — Get a node by ID
- `trackhs-pp-cli nodes list` — List all nodes
- `trackhs-pp-cli nodes update` — Update a node

**owners** — Operations on owners

- `trackhs-pp-cli owners create` — Create a new owner
- `trackhs-pp-cli owners get` — Get an owner by ID
- `trackhs-pp-cli owners list` — List all owners

**payment_methods** — Operations on payment methods

- `trackhs-pp-cli payment-methods create` — Create a payment method
- `trackhs-pp-cli payment-methods get` — Get a payment method by ID
- `trackhs-pp-cli payment-methods list` — List all payment methods

**payment_types** — Operations on payment types

- `trackhs-pp-cli payment-types get` — Get a payment type by ID
- `trackhs-pp-cli payment-types list` — List all payment types

**promo_codes** — Operations on promo codes

- `trackhs-pp-cli promo-codes create` — Create a promo code
- `trackhs-pp-cli promo-codes get` — Get a promo code by ID
- `trackhs-pp-cli promo-codes list` — List all promo codes

**quotes** — Operations on quotes

- `trackhs-pp-cli quotes create` — Create a quote
- `trackhs-pp-cli quotes get` — Get a quote by ID
- `trackhs-pp-cli quotes list` — List all quotes

**quotes_v2** — Operations on quotes v2

- `trackhs-pp-cli quotes-v2 create` — Create a quote (v2)
- `trackhs-pp-cli quotes-v2 get` — Get a quote by ID (v2)
- `trackhs-pp-cli quotes-v2 list` — List all quotes (v2)

**rate_types** — Operations on rate types

- `trackhs-pp-cli rate-types get` — Get a rate type by ID
- `trackhs-pp-cli rate-types list` — List all rate types

**rates** — Operations on rates

- `trackhs-pp-cli rates create` — Create a rate
- `trackhs-pp-cli rates get` — Get a rate by ID
- `trackhs-pp-cli rates list` — List all rates

**reservations** — Operations on reservations

- `trackhs-pp-cli reservations create` — Create a new reservation
- `trackhs-pp-cli reservations get` — Get a reservation by ID
- `trackhs-pp-cli reservations list` — List all reservations
- `trackhs-pp-cli reservations update` — Update a reservation

**reservations_v2** — Operations on reservations v2

- `trackhs-pp-cli reservations-v2 breakdown` — Get reservation breakdown
- `trackhs-pp-cli reservations-v2 get` — Get a reservation by ID (v2)
- `trackhs-pp-cli reservations-v2 import` — Import reservations
- `trackhs-pp-cli reservations-v2 list` — List all reservations (v2)

**sales_links** — Operations on CRM sales links

- `trackhs-pp-cli sales-links create` — Create a sales link
- `trackhs-pp-cli sales-links get` — Get a sales link by ID
- `trackhs-pp-cli sales-links list` — List all sales links

**security_codes** — Operations on security codes

- `trackhs-pp-cli security-codes get` — Get a security code by ID
- `trackhs-pp-cli security-codes list` — List all security codes


### Finding the right command

When you know what you want to do but not which command does it, ask the CLI directly:

```bash
trackhs-pp-cli which "<capability in your own words>"
```

`which` resolves a natural-language capability query to the best matching command from this CLI's curated feature index. Exit code `0` means at least one match; exit code `2` means no confident match — fall back to `--help` or use a narrower query.

## Auth Setup

Run `trackhs-pp-cli auth setup` for the URL and steps to obtain a token (add `--launch` to open the URL). Then store it:

```bash
trackhs-pp-cli auth set-token YOUR_TOKEN_HERE
```

Or set `TRACKHS_API_TOKEN` as an environment variable.

Run `trackhs-pp-cli doctor` to verify setup.

## Agent Mode

Add `--agent` to any command. Expands to: `--json --compact --no-input --no-color --yes`.

- **Pipeable** — JSON on stdout, errors on stderr
- **Filterable** — `--select` keeps a subset of fields. Dotted paths descend into nested structures; arrays traverse element-wise. Critical for keeping context small on verbose APIs:

  ```bash
  trackhs-pp-cli amenities list --agent --select id,name,status
  ```
- **Previewable** — `--dry-run` shows the request without sending
- **Offline-friendly** — sync/search commands can use the local SQLite store when available
- **Non-interactive** — never prompts, every input is a flag
- **Explicit retries** — use `--idempotent` only when an already-existing create should count as success

### Response envelope

Commands that read from the local store or the API wrap output in a provenance envelope:

```json
{
  "meta": {"source": "live" | "local", "synced_at": "...", "reason": "..."},
  "results": <data>
}
```

Parse `.results` for data and `.meta.source` to know whether it's live or local. A human-readable `N results (live)` summary is printed to stderr only when stdout is a terminal AND no machine-format flag (`--json`, `--csv`, `--compact`, `--quiet`, `--plain`, `--select`) is set — piped/agent consumers and explicit-format runs get pure JSON on stdout.

## Agent Feedback

When you (or the agent) notice something off about this CLI, record it:

```
trackhs-pp-cli feedback "the --since flag is inclusive but docs say exclusive"
trackhs-pp-cli feedback --stdin < notes.txt
trackhs-pp-cli feedback list --json --limit 10
```

Entries are stored locally at `~/.local/share/trackhs-pp-cli/feedback.jsonl`. They are never POSTed unless `TRACKHS_FEEDBACK_ENDPOINT` is set AND either `--send` is passed or `TRACKHS_FEEDBACK_AUTO_SEND=true`. Default behavior is local-only.

Write what *surprised* you, not a bug report. Short, specific, one line: that is the part that compounds.

## Output Delivery

Every command accepts `--deliver <sink>`. The output goes to the named sink in addition to (or instead of) stdout, so agents can route command results without hand-piping. Three sinks are supported:

| Sink | Effect |
|------|--------|
| `stdout` | Default; write to stdout only |
| `file:<path>` | Atomically write output to `<path>` (tmp + rename) |
| `webhook:<url>` | POST the output body to the URL (`application/json` or `application/x-ndjson` when `--compact`) |

Unknown schemes are refused with a structured error naming the supported set. Webhook failures return non-zero and log the URL + HTTP status on stderr.

## Named Profiles

A profile is a saved set of flag values, reused across invocations. Use it when a scheduled agent calls the same command every run with the same configuration - HeyGen's "Beacon" pattern.

```
trackhs-pp-cli profile save briefing --json
trackhs-pp-cli --profile briefing amenities list
trackhs-pp-cli profile list --json
trackhs-pp-cli profile show briefing
trackhs-pp-cli profile delete briefing --yes
```

Explicit flags always win over profile values; profile values win over defaults. `agent-context` lists all available profiles under `available_profiles` so introspecting agents discover them at runtime.

## Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Success |
| 2 | Usage error (wrong arguments) |
| 3 | Resource not found |
| 4 | Authentication required |
| 5 | API error (upstream issue) |
| 7 | Rate limited (wait and retry) |
| 10 | Config error |

## Argument Parsing

Parse `$ARGUMENTS`:

1. **Empty, `help`, or `--help`** → show `trackhs-pp-cli --help` output
2. **Starts with `install`** → ends with `mcp` → MCP installation; otherwise → see Prerequisites above
3. **Anything else** → Direct Use (execute as CLI command with `--agent`)

## MCP Server Installation

Install the MCP binary from this CLI's published public-library entry or pre-built release, then register it:

```bash
claude mcp add trackhs-pp-mcp -- trackhs-pp-mcp
```

Verify: `claude mcp list`

## Direct Use

1. Check if installed: `which trackhs-pp-cli`
   If not found, offer to install (see Prerequisites at the top of this skill).
2. Match the user query to the best command from the Unique Capabilities and Command Reference above.
3. Execute with the `--agent` flag:
   ```bash
   trackhs-pp-cli <command> [subcommand] [args] --agent
   ```
4. If ambiguous, drill into subcommand help: `trackhs-pp-cli <command> --help`.
