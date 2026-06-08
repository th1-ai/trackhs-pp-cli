# Trackhs CLI

CLI for trackhs

Created by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `trackhs-pp-cli` binary and the `pp-trackhs` agent skill (Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, and other agents supported by the upstream [`skills`](https://github.com/vercel-labs/skills) CLI) in one shot:

```bash
npx -y @mvanhorn/printing-press-library install trackhs
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press-library install trackhs --cli-only
```

For skill only — installs the skill into the same agents as the default command above, but skips the CLI binary (use this to update or reinstall just the skill):

```bash
npx -y @mvanhorn/printing-press-library install trackhs --skill-only
```

To constrain the skill install to one or more specific agents (repeatable — agent names match the [`skills`](https://github.com/vercel-labs/skills) CLI):

```bash
npx -y @mvanhorn/printing-press-library install trackhs --agent claude-code
npx -y @mvanhorn/printing-press-library install trackhs --agent claude-code --agent codex
```

### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/trackhs-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

Install the CLI binary first. The installer writes binaries to a per-user managed bin directory by default: `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows.

```bash
npx -y @mvanhorn/printing-press-library install trackhs --cli-only
```

Then install the focused Hermes skill.

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-trackhs --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-trackhs --force
```

Restart the Hermes session or gateway if the newly installed skill is not visible immediately.

## Install for OpenClaw
Install both the CLI binary and the focused OpenClaw skill. The installer defaults binaries to a per-user bin directory (`$HOME/.local/bin` on macOS/Linux, `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows):

```bash
npx -y @mvanhorn/printing-press-library install trackhs --agent openclaw
```

Restart the OpenClaw session or gateway if the newly installed skill is not visible immediately.

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/trackhs-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.
3. Fill in `TRACKHS_API_TOKEN` when Claude Desktop prompts you.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "trackhs": {
      "command": "trackhs-pp-mcp",
      "env": {
        "TRACKHS_API_TOKEN": "<your-key>"
      }
    }
  }
}
```

</details>

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Set Up Credentials

Get your access token from your API provider's developer portal, then store it:

```bash
trackhs-pp-cli auth set-token YOUR_TOKEN_HERE
```

Or set it via environment variable:

```bash
export TRACKHS_API_TOKEN="your-token-here"
```

### 3. Verify Setup

```bash
trackhs-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
trackhs-pp-cli amenities list
```

## Usage

Run `trackhs-pp-cli --help` for the full command reference and flag list.

## Commands

### accounting

Operations on accounting

- **`trackhs-pp-cli accounting get-transaction`** - Get an accounting transaction by ID
- **`trackhs-pp-cli accounting list-accounts`** - List accounting accounts
- **`trackhs-pp-cli accounting list-transactions`** - List accounting transactions

### amenities

Operations on amenities

- **`trackhs-pp-cli amenities create`** - Create an amenity
- **`trackhs-pp-cli amenities get`** - Get an amenity by ID
- **`trackhs-pp-cli amenities list`** - List all amenities

### booking_fees

Operations on booking fees

- **`trackhs-pp-cli booking-fees create`** - Create a booking fee
- **`trackhs-pp-cli booking-fees get`** - Get a booking fee by ID
- **`trackhs-pp-cli booking-fees list`** - List all booking fees

### channels

Operations on channels

- **`trackhs-pp-cli channels get`** - Get a channel by ID
- **`trackhs-pp-cli channels list`** - List all channels

### charges

Operations on charges

- **`trackhs-pp-cli charges create`** - Create a charge
- **`trackhs-pp-cli charges get`** - Get a charge by ID
- **`trackhs-pp-cli charges list`** - List all charges

### checks

Operations on checks

- **`trackhs-pp-cli checks create`** - Create a check
- **`trackhs-pp-cli checks get`** - Get a check by ID
- **`trackhs-pp-cli checks list`** - List all checks

### crm

Operations on CRM contacts

- **`trackhs-pp-cli crm create-contact`** - Create a CRM contact
- **`trackhs-pp-cli crm get-contact`** - Get a CRM contact by ID
- **`trackhs-pp-cli crm list-contacts`** - List CRM contacts
- **`trackhs-pp-cli crm update-contact`** - Update a CRM contact

### date_groups

Operations on date groups

- **`trackhs-pp-cli date-groups create`** - Create a date group
- **`trackhs-pp-cli date-groups get`** - Get a date group by ID
- **`trackhs-pp-cli date-groups list`** - List all date groups

### deposits

Operations on deposits

- **`trackhs-pp-cli deposits create`** - Create a deposit
- **`trackhs-pp-cli deposits get`** - Get a deposit by ID
- **`trackhs-pp-cli deposits list`** - List all deposits

### documents

Operations on documents

- **`trackhs-pp-cli documents create`** - Create a document
- **`trackhs-pp-cli documents get`** - Get a document by ID
- **`trackhs-pp-cli documents list`** - List all documents

### folios

Operations on folios

- **`trackhs-pp-cli folios create`** - Create a folio
- **`trackhs-pp-cli folios get`** - Get a folio by ID
- **`trackhs-pp-cli folios list`** - List all folios

### groups

Operations on groups (beta)

- **`trackhs-pp-cli groups create`** - Create a group
- **`trackhs-pp-cli groups get`** - Get a group by ID
- **`trackhs-pp-cli groups list`** - List all groups

### guest_communications

Operations on guest communications

- **`trackhs-pp-cli guest-communications create`** - Send a guest communication
- **`trackhs-pp-cli guest-communications get`** - Get a guest communication by ID
- **`trackhs-pp-cli guest-communications list`** - List all guest communications

### housekeeping

Operations on housekeeping

- **`trackhs-pp-cli housekeeping create-task`** - Create a housekeeping task
- **`trackhs-pp-cli housekeeping get-task`** - Get a housekeeping task by ID
- **`trackhs-pp-cli housekeeping list-tasks`** - List housekeeping tasks
- **`trackhs-pp-cli housekeeping update-task`** - Update a housekeeping task

### maintenance

Operations on maintenance

- **`trackhs-pp-cli maintenance create-work-order`** - Create a work order
- **`trackhs-pp-cli maintenance get-work-order`** - Get a work order by ID
- **`trackhs-pp-cli maintenance list-work-orders`** - List maintenance work orders
- **`trackhs-pp-cli maintenance update-work-order`** - Update a work order

### node_types

Operations on node types

- **`trackhs-pp-cli node-types get`** - Get a node type by ID
- **`trackhs-pp-cli node-types list`** - List all node types

### nodes

Operations on nodes (properties/units)

- **`trackhs-pp-cli nodes create`** - Create a new node
- **`trackhs-pp-cli nodes get`** - Get a node by ID
- **`trackhs-pp-cli nodes list`** - List all nodes
- **`trackhs-pp-cli nodes update`** - Update a node

### owners

Operations on owners

- **`trackhs-pp-cli owners create`** - Create a new owner
- **`trackhs-pp-cli owners get`** - Get an owner by ID
- **`trackhs-pp-cli owners list`** - List all owners

### payment_methods

Operations on payment methods

- **`trackhs-pp-cli payment-methods create`** - Create a payment method
- **`trackhs-pp-cli payment-methods get`** - Get a payment method by ID
- **`trackhs-pp-cli payment-methods list`** - List all payment methods

### payment_types

Operations on payment types

- **`trackhs-pp-cli payment-types get`** - Get a payment type by ID
- **`trackhs-pp-cli payment-types list`** - List all payment types

### promo_codes

Operations on promo codes

- **`trackhs-pp-cli promo-codes create`** - Create a promo code
- **`trackhs-pp-cli promo-codes get`** - Get a promo code by ID
- **`trackhs-pp-cli promo-codes list`** - List all promo codes

### quotes

Operations on quotes

- **`trackhs-pp-cli quotes create`** - Create a quote
- **`trackhs-pp-cli quotes get`** - Get a quote by ID
- **`trackhs-pp-cli quotes list`** - List all quotes

### quotes_v2

Operations on quotes v2

- **`trackhs-pp-cli quotes-v2 create`** - Create a quote (v2)
- **`trackhs-pp-cli quotes-v2 get`** - Get a quote by ID (v2)
- **`trackhs-pp-cli quotes-v2 list`** - List all quotes (v2)

### rate_types

Operations on rate types

- **`trackhs-pp-cli rate-types get`** - Get a rate type by ID
- **`trackhs-pp-cli rate-types list`** - List all rate types

### rates

Operations on rates

- **`trackhs-pp-cli rates create`** - Create a rate
- **`trackhs-pp-cli rates get`** - Get a rate by ID
- **`trackhs-pp-cli rates list`** - List all rates

### reservations

Operations on reservations

- **`trackhs-pp-cli reservations create`** - Create a new reservation
- **`trackhs-pp-cli reservations get`** - Get a reservation by ID
- **`trackhs-pp-cli reservations list`** - List all reservations
- **`trackhs-pp-cli reservations update`** - Update a reservation

### reservations_v2

Operations on reservations v2

- **`trackhs-pp-cli reservations-v2 breakdown`** - Get reservation breakdown
- **`trackhs-pp-cli reservations-v2 get`** - Get a reservation by ID (v2)
- **`trackhs-pp-cli reservations-v2 import`** - Import reservations
- **`trackhs-pp-cli reservations-v2 list`** - List all reservations (v2)

### sales_links

Operations on CRM sales links

- **`trackhs-pp-cli sales-links create`** - Create a sales link
- **`trackhs-pp-cli sales-links get`** - Get a sales link by ID
- **`trackhs-pp-cli sales-links list`** - List all sales links

### security_codes

Operations on security codes

- **`trackhs-pp-cli security-codes get`** - Get a security code by ID
- **`trackhs-pp-cli security-codes list`** - List all security codes


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
trackhs-pp-cli amenities list

# JSON for scripting and agents
trackhs-pp-cli amenities list --json

# Filter to specific fields
trackhs-pp-cli amenities list --json --select id,name,status

# Dry run — show the request without sending
trackhs-pp-cli amenities list --dry-run

# Agent mode — JSON + compact + no prompts in one flag
trackhs-pp-cli amenities list --agent
```

## Agent Usage

This CLI is designed for AI agent consumption:

- **Non-interactive** - never prompts, every input is a flag
- **Pipeable** - `--json` output to stdout, errors to stderr
- **Filterable** - `--select id,name` returns only fields you need
- **Previewable** - `--dry-run` shows the request without sending
- **Explicit retries** - add `--idempotent` to create retries when a no-op success is acceptable
- **Confirmable** - `--yes` for explicit confirmation of destructive actions
- **Piped input** - write commands can accept structured input when their help lists `--stdin`
- **Offline-friendly** - sync/search commands can use the local SQLite store when available
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `4` auth error, `5` API error, `7` rate limited, `10` config error.

## Health Check

```bash
trackhs-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/trackhs-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `TRACKHS_API_TOKEN` | per_call | Yes | Set to your API credential. |

### agentcookie (optional)

If you use agentcookie to sync secrets across machines, this CLI auto-adopts agentcookie-managed credentials with no extra setup. When the daemon writes to this CLI's config, `trackhs-pp-cli doctor` reports `agentcookie: detected` and `auth-status` labels the source as `agentcookie`. Skip this section if you don't use agentcookie - the CLI works the same as any other.

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `trackhs-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $TRACKHS_API_TOKEN`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
