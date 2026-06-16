# Prediction Market Research Loop

Use this for Polymarket/Kalshi-style market research.

## Loop

1. Resolve exact market question and rules.
2. Identify resolution source.
3. Check current price, liquidity, spread, and order book depth.
4. Estimate base rate and outside-view probability.
5. Build inside-view scenario tree.
6. Compare fair value to market price after fees/spread/slippage.
7. Identify information edge, if any.
8. Define invalidation and review trigger.
9. Assign disposition.

## Guardrails

- Wide spreads can erase apparent edge.
- Resolution rules matter more than vibes.
- A prediction can be correct and still be a bad trade.
- Treat social media conviction as sentiment data, not evidence.
