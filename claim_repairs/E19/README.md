# E19 — Three-state reconstruction above threshold

## Original associated claim

The broader reconstruction-threshold result family gives an exact threshold, including both reconstruction above threshold and nonreconstruction at or below threshold, together with related four-state and stochastic-block-model consequences.

## Selected formal target

The pinned `ComparatorChallenges/ThreeStateSupercritical.lean` file establishes only the supercritical reconstruction direction for the symmetric three-state model.

It contains selected theorems for both regular trees and observed Poisson trees:

- on a regular \(b\)-ary tree, reconstruction occurs when \(b\lambda^2 > 1\);
- on an observed Poisson tree of mean \(d\), reconstruction occurs when \(d\lambda^2 > 1\).

The selected target does not assert the corresponding subcritical or equality nonreconstruction direction.

## Minimal repaired claim

> For the symmetric three-state broadcast process, reconstruction occurs above the Kesten–Stigum threshold on regular \(b\)-ary trees and observed Poisson trees.


This preserves the scope actually certified by the selected comparator while excluding the exact-threshold, four-state, and stochastic-block-model claims that are not supplied by this selected target.

## Certified relation

`E19_ClaimRepair.lean` defines the repaired claim as the conjunction of the selected regular-tree and Poisson-tree supercritical reconstruction statements.

It proves the regular-tree component directly from `regular_supercritical` and the Poisson-tree component directly from `poisson_supercritical`.

The repair does not assert nonreconstruction at or below threshold and therefore does not claim an exact threshold.

## Frozen audit evidence

The original E19 audit artifacts remain unchanged. They establish the theorem-strength distinction motivating this repair: an exact threshold statement implies its supercritical reconstruction half, but the supercritical half does not imply the missing nonreconstruction direction.

The surrounding implementation also contains additional unselected results, so this repair is intentionally a statement about the selected formal target rather than a claim that the entire development contains only supercritical theorems.

## To run

```
cd openai-math/lean
mkdir -p audit_vendor/ComparatorChallenges

curl -L \
  https://raw.githubusercontent.com/openai/math/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/ComparatorChallenges/ThreeStateSupercritical.lean \
  -o audit_vendor/ComparatorChallenges/ThreeStateSupercritical.lean

ROOT="$(pwd)"

lake env lean \
  -o "$ROOT/audit_vendor/ComparatorChallenges/ThreeStateSupercritical.olean" \
  "$ROOT/audit_vendor/ComparatorChallenges/ThreeStateSupercritical.lean"

BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

lake env env \
  LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
  lean "$ROOT/../../claim_repairs/E19/E19_ClaimRepair.lean"
```

and

```
shasum -a 256 audit_vendor/ComparatorChallenges/ThreeStateSupercritical.lean
ba58eb22214f0b654fd1d5b4ca26b69b395c61409084e63c486f593c7e5330f8  audit_vendor/ComparatorChallenges/ThreeStateSupercritical.lean
```


## Pinned source

This repair is checked against the OpenAI Math comparator at the exact
revision used by the original E19 audit:

- Repository: `openai/math`
- Commit: `fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`
- Source: `lean/ComparatorChallenges/ThreeStateSupercritical.lean`
- Vendored source SHA-256: `ba58eb22214f0b654fd1d5b4ca26b69b395c61409084e63c486f593c7e5330f8`
