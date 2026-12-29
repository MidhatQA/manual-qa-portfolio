# Hypothetical sample defects — WalletWise

These are examples for demonstrating defect-writing format, not issues observed in a real application.

## WW-BUG-001 — Repeated confirmation may create duplicate transfer
- Severity/Priority: Proposed Critical / High
- Steps: Start a valid transfer; reach confirmation; tap Confirm repeatedly during processing.
- Expected: One transaction only; button shows processing/disabled state.
- Hypothetical actual: More than one request may be accepted.
- Evidence to capture on reproduction: screen recording and sanitized timestamps.
- Status: Example only — not executed.

## WW-BUG-002 — Dashboard balance may remain stale after transfer
- Severity/Priority: Proposed Major / High
- Steps: Note balance; complete transfer; return to dashboard.
- Expected: Updated balance is displayed.
- Hypothetical actual: Previous balance remains until refresh.
- Evidence: before/after screenshots and test transaction reference.
- Status: Example only — not executed.
