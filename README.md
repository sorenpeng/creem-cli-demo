# Creem CLI Demo

CLI verification scripts for [Creem](https://creem.io) payment workflows.

## verify-checkout.sh

Verifies the full payment chain after a test purchase — checkout, subscription, and transaction status in one command.

### Usage

```bash
chmod +x verify-checkout.sh
./verify-checkout.sh <checkout_id>
```

### Example

```bash
./verify-checkout.sh ch_3maG1MXsrJLQC1FRzu8lrA
```

Output:

```
Verifying checkout ch_3maG1MXsrJLQC1FRzu8lrA...
Checkout: completed
Subscription: active
Transaction: paid
✓ All good — full chain verified
```

### Prerequisites

- [Creem CLI](https://docs.creem.io/ai/for-humans/cli) installed and logged in
- [jq](https://jqlang.github.io/jq/) installed

### AI Agent Integration

Point your AI coding assistant (Claude Code, Codex, Cursor, etc.) to [creem.io/SKILL.md](https://creem.io/SKILL.md) for the full CLI reference.

## Resources

- [Blog post](https://sorenpeng.com/blog/Creem-CLI-Developer-Workflow)
- [Creem CLI docs](https://docs.creem.io/ai/for-humans/cli)
- [SKILL.md — CLI reference for AI agents](https://creem.io/SKILL.md)
