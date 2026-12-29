# Hypothetical sample defects — ShopEase

These are illustrative examples only and have not been observed in a live store.

## SE-BUG-001 — Cart subtotal does not update after quantity change
- Proposed severity/priority: Major / High
- Steps: Add an item; open cart; increase quantity.
- Expected: Subtotal and order total recalculate using the new quantity.
- Hypothetical actual: Previous subtotal remains visible.
- Evidence to capture: cart screenshot before and after quantity change.
- Status: Example only — not executed.

## SE-BUG-002 — Invalid coupon is applied without validation
- Proposed severity/priority: Major / High
- Steps: Add eligible product; enter invalid coupon; apply.
- Expected: Coupon is rejected and total remains unchanged.
- Hypothetical actual: Discount line appears despite invalid code.
- Evidence: sanitized checkout screenshot and test data.
- Status: Example only — not executed.
