# E9 — Heilbronn triangle problem

## Original associated claim

There is a positive power improvement for the Heilbronn triangle problem for every sufficiently large number of points.

## Selected formal target

The pinned `ComparatorChallenges/HeilbronnTriangle.lean` theorem establishes a positive exponent improvement along a sequence of numbers of points tending to infinity.

It does not assert the improved bound for every sufficiently large number of points.

## Minimal repaired claim

> There is a positive power improvement for the Heilbronn triangle problem along an unbounded sequence of numbers of points.

More precisely, the comparator provides a sequence `n j` tending to infinity and, for every index `j`, a configuration of `n j` points satisfying the stated power-improved lower bound.

## Certified relation

`E9_ClaimRepair.lean` defines the repaired claim with the same quantifier structure as the pinned theorem and proves it directly from `heilbronn_power_lower_bound`.

The repair does not replace the unbounded-sequence quantifier by an eventual-all-sizes quantifier.

## Frozen audit evidence

The original E9 audit artifacts remain unchanged. They establish the quantifier distinction motivating this repair: a statement holding for every sufficiently large size implies occurrence along an unbounded subsequence, but the converse does not hold in general.

## To run

```
cd openai-math/lean

mkdir -p audit_vendor/ComparatorChallenges

curl -L \
  https://raw.githubusercontent.com/openai/math/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/ComparatorChallenges/HeilbronnTriangle.lean \
  -o audit_vendor/ComparatorChallenges/HeilbronnTriangle.lean

ROOT="$(pwd)"

lake env lean \
  -o "$ROOT/audit_vendor/ComparatorChallenges/HeilbronnTriangle.olean" \
  "$ROOT/audit_vendor/ComparatorChallenges/HeilbronnTriangle.lean"

BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

lake env env \
  LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
  lean "$ROOT/../../claim_repairs/E9/E9_ClaimRepair.lean"

shasum -a 256 audit_vendor/ComparatorChallenges/HeilbronnTriangle.lean
```


## Pinned source

This repair is checked against the OpenAI Math comparator at the exact
revision used by the original E9 audit:

- Repository: `openai/math`
- Commit: `fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`
- Source: `lean/ComparatorChallenges/HeilbronnTriangle.lean`
- Vendored source SHA-256: `9e12bbd748dff7adf89cabd85e9e1c5321415d6827ce125755d13b4e17dcafa3`

The pinned comparator contains declarations using `sorry`; this repair
audits the scope of the proposition formalized by the comparator and does
not independently reprove the underlying mathematical result.
