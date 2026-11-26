# E12 — Hyperbolicity cones

## Original associated claim

Some hyperbolicity cone is not a spectrahedral shadow, equivalently it
admits no finite affine semidefinite lift.

## Selected formal target

The pinned `ComparatorChallenges/HyperbolicCones.lean` theorem proves
for its explicit cone that no positive-size linear matrix pencil in the
original ambient coordinates has PSD region equal to that cone.

## Minimal repaired claim

> The explicit hyperbolicity cone formalized by the comparator is not
> spectrahedral in its original coordinates.

This does not assert that the cone has no spectrahedral shadow or no
finite semidefinite lift.

## Certified relation

`E12_ClaimRepair.lean` proves

    RepairedClaim ↔ SelectedFormalTarget

and proves that the final conjunct of the pinned OpenAI `main_result`
establishes `SelectedFormalTarget`.

## Frozen audit evidence

The original audit artifacts remain unchanged:

- `../../experiments/E12-Hyperbolicity-Cones.md`
- `../../results/E12-B.json`
- `../../src/hyperbolic_no_lift_bridge.lean`
- `../../src/hyperbolic_scope_separation_witness.lean`
- `../../src/hyperbolic_cones_source_fidelity.lean`

Those artifacts establish the stronger scope distinction:

    no semidefinite lift → no direct spectrahedral representation

but not conversely.


## To Run

```
cd openai-math/lean
mkdir -p audit_vendor/ComparatorChallenges


curl -L \
  https://raw.githubusercontent.com/openai/math/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/ComparatorChallenges/HyperbolicCones.lean \
  -o audit_vendor/ComparatorChallenges/HyperbolicCones.lean

ROOT="$(pwd)"

lake env lean \
  -o "$ROOT/audit_vendor/ComparatorChallenges/HyperbolicCones.olean" \
  "$ROOT/audit_vendor/ComparatorChallenges/HyperbolicCones.lean"

BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

lake env env \
  LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
  lean "$ROOT/../../claim_repairs/E12/E12_ClaimRepair.lean"
``` 

finishes cleanly.

Original claim
no spectrahedral shadow / no finite SDP lift

Repaired claim
the explicit hyperbolicity cone formalized by the comparator is not spectrahedral in its original coordinates

and Lean has checked that our repaired proposition is exactly equivalent to the formal target selected from main_result.

```
shasum -a 256 audit_vendor/ComparatorChallenges/HyperbolicCones.lean
88c428351740c111e39d35aed94f3cfc08010f3dce0d9589ca5bcfde8308f9bf  audit_vendor/ComparatorChallenges/HyperbolicCones.lean
```

