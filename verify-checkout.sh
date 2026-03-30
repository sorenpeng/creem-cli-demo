#!/bin/bash
# Run after a test purchase to verify the full chain
CHECKOUT_ID=$1

echo "Verifying checkout $CHECKOUT_ID..."

STATUS=$(creem checkouts get $CHECKOUT_ID --json | jq -r '.status')
echo "Checkout: $STATUS"

SUB=$(creem subscriptions list --status active --json | jq -r '.items[-1].status')
echo "Subscription: $SUB"

TXN=$(creem transactions list --limit 1 --json | jq -r '.items[0].status')
echo "Transaction: $TXN"

if [ "$STATUS" = "completed" ] && [ "$SUB" = "active" ] && [ "$TXN" = "paid" ]; then
  echo "✓ All good — full chain verified"
else
  echo "✗ Something broke. Check webhook handler."
fi
