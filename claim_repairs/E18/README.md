# E18 — Random 3-SAT variance

## Original associated claim

The hitting-time variance for random 3-SAT is linear in the number of variables:

\[
\mathrm{Var}(H_n)=\Theta(n).
\]

## Selected formal target

The pinned `ComparatorChallenges/SATVariance.lean` theorem establishes, for \(k=3\),

- an upper bound of order \(O(n\log n)\); and
- an eventual positive linear lower bound of order \(\Omega(n)\).

It does not establish a linear \(O(n)\) upper bound.

## Minimal repaired claim

> For random 3-SAT, the formalized hitting-time variance has an eventual positive linear lower bound and an \(O(n\log n)\) upper bound.

This preserves the quantitative content actually supplied by the comparator while removing the unsupported strengthening from \(O(n\log n)\) to \(O(n)\).

The stronger \(\Theta(n)\) claim may be supported by the later result family; this repair states only that it is not supplied by the selected \(k=3\) comparator audited here.

## Certified relation

`E18_ClaimRepair.lean` defines the repaired claim using the same lower- and upper-bound structure supplied by the pinned comparator and proves it from `variance_main` specialized to \(k=3\).

The repair does not assert \(\Theta(n)\) variance and does not attempt to derive a linear upper bound from the \(O(n\log n)\) bound.

## Frozen audit evidence

The original E18 audit artifacts remain unchanged. They establish the quantitative-strength distinction motivating this repair: a linear upper bound implies the selected \(O(n\log n)\) upper bound, but the converse does not hold in general.


## To run

```
cd openai-math/lean
mkdir -p audit_vendor/ComparatorChallenges

curl -L \
  https://raw.githubusercontent.com/openai/math/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/ComparatorChallenges/SATVariance.lean \
  -o audit_vendor/ComparatorChallenges/SATVariance.lean

ROOT="$(pwd)"

lake env lean \
  -o "$ROOT/audit_vendor/ComparatorChallenges/SATVariance.olean" \
  "$ROOT/audit_vendor/ComparatorChallenges/SATVariance.lean"

BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

lake env env \
  LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
  lean "$ROOT/../../claim_repairs/E18/E18_ClaimRepair.lean"
```

and

```
shasum -a 256 audit_vendor/ComparatorChallenges/SATVariance.lean
8f93bd2b1d89a67b7c19ed9e52d713820344eaa8db1e7d811ed63437bc5b6f3a  audit_vendor/ComparatorChallenges/SATVariance.lean
```

