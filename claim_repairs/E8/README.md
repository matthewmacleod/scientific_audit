# E8 — Irrational triangular billiards

## Original associated claim

Irrational triangular billiards are weakly mixing.

## Selected formal target

The pinned `ComparatorChallenges/IrrationalTriangleBilliard.lean` theorem establishes a collection of properties of the formalized billiard flow. Its final conjunct states ordinary ergodicity: every measurable invariant set has measure zero or one.

It does not formalize weak mixing.

## Minimal repaired claim

> For a triangle with an irrational angle, the billiard flow formalized by the pinned comparator is ergodic.

This weakens the associated claim from weak mixing to ordinary ergodicity while preserving the mathematical object and hypotheses represented by the comparator.

## Certified relation

`E8_ClaimRepair.lean` defines the repaired claim as the ergodicity statement appearing in the pinned comparator and proves

```text
MainConclusion Q → RepairedClaim Q
```

for every formalized triangle `Q`.

It then applies the pinned theorem `irrational_triangle_billiard` to obtain the repaired claim whenever `Q.HasIrrationalAngle`.

The repair does not assert weak mixing and does not attempt to derive weak mixing from ergodicity.

## Frozen audit evidence

The original E8 audit artifacts remain unchanged. They establish the scope distinction motivating this repair: weak mixing is a strictly stronger dynamical property than ordinary ergodicity, so an ergodicity theorem cannot by itself certify the weak-mixing claim.

## To run


```
cd openai-math/lean
mkdir -p audit_vendor/ComparatorChallenges

curl -L \
  https://raw.githubusercontent.com/openai/math/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/ComparatorChallenges/IrrationalTriangleBilliard.lean \
  -o audit_vendor/ComparatorChallenges/IrrationalTriangleBilliard.lean

ROOT="$(pwd)"

lake env lean \
  -o "$ROOT/audit_vendor/ComparatorChallenges/IrrationalTriangleBilliard.olean" \
  "$ROOT/audit_vendor/ComparatorChallenges/IrrationalTriangleBilliard.lean"

BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

lake env env \
  LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
  lean "$ROOT/../../claim_repairs/E8/E8_ClaimRepair.lean"

```

- Repository: `openai/math`
- Commit: `fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`
- Source: `lean/ComparatorChallenges/IrrationalTriangleBilliard.lean`
- Vendored source SHA-256: `d238a65034c46d0b86f12833bb65e1f322beefd1927238bd870f3787e2c7a990`

The pinned comparator contains a `sorry`; this repair audits the scope of
the proposition formalized by the comparator and does not independently
reprove the underlying mathematical result.
