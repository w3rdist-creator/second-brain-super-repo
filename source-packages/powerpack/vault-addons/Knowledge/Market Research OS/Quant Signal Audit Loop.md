# Quant Signal Audit Loop

Use this when evaluating an alpha signal, backtest, indicator, model, or strategy claim.

## Audit checklist

1. Define prediction target.
2. Define universe.
3. Define timestamp discipline.
4. Check for lookahead leakage.
5. Check survivorship bias.
6. Include transaction costs and slippage.
7. Compare against naive benchmarks.
8. Check regime sensitivity.
9. Check capacity/liquidity.
10. Run out-of-sample or walk-forward logic.
11. Record degradation/failure cases.

## Minimum output

```text
Signal:
Target:
Universe:
Data source:
Backtest window:
Leakage check:
Cost/slippage model:
Benchmark:
Regime sensitivity:
Capacity/liquidity:
Failure modes:
Disposition:
```

## Dispositions

- `invalid`
- `needs_data`
- `research_lead`
- `paper_candidate`
- `watch`

## Rule

A beautiful chart is not evidence until timestamp discipline, costs, universe definition, and benchmark comparison are clear.
