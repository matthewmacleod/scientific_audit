# E5 claim repair: mass-action permanence

## Original associated claim

The later family-level permanence claim is classwise uniform: for a
positive stoichiometric compatibility class, one common compact
absorbing set, equivalently one common positive concentration scale,
works for all positive initial states in the class. The entry time may
depend on the individual trajectory.

Schematically, the relevant uniformity is

    exists epsilon_C, forall x0 in C, ...

## Selected formal target

The pinned `MassAction.lean` Comparator states the earlier pointwise
boundedness-and-persistence result. For each positive initial state
`x0`, there exists an `epsilon` in `(0,1)` such that every global
forward solution from that initial state remains between `epsilon`
and `epsilon^-1` in every coordinate for all nonnegative time.

The epsilon witness occurs after `x0` and may therefore depend on the
initial state:

    forall x0, exists epsilon(x0), ...

## Minimal repaired claim

For every positive initial state of a finite weakly reversible
mass-action system with positive rate constants, there exists an
initial-state-dependent reciprocal concentration bound that holds for
every global forward solution for all nonnegative time.

The repaired claim does **not** assert a single classwise-uniform
epsilon or a common absorbing set for an entire stoichiometric
compatibility class.

## Certified relation

`E5_ClaimRepair.lean` imports the exact pinned Comparator and proves:

1. the pinned Comparator theorem supplies the selected formal target;
2. the minimal repaired claim is definitionally equivalent to that
   target; and
3. the pinned theorem therefore supplies the repaired claim.

This is an additive claim-repair certificate. It does not modify the
frozen E5 experiment or convert the weaker pointwise theorem into the
later classwise-uniform permanence result.

## Frozen source

- Repository: `openai/math`
- Commit: `fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`
- Source: `lean/ComparatorChallenges/MassAction.lean`
- Vendored source: `openai-math/lean/audit_vendor/ComparatorChallenges/MassAction.lean`
- SHA-256: `7fc1497663e433a087203ad3778bc85b81c48588ba4df9e3ff949a23782a0000`

The pinned Comparator contains `sorry`. Accordingly, this package
machine-checks the relation between the selected formal target and the
repaired claim relative to the pinned Comparator theorem; it does not
independently re-prove the underlying mass-action result.

## Verification

From `openai-math/lean`:

```
    ROOT="$(pwd)"
    BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

    lake env lean \
      -o "$ROOT/audit_vendor/ComparatorChallenges/MassAction.olean" \
      "$ROOT/audit_vendor/ComparatorChallenges/MassAction.lean"

    lake env env \
      LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
      lean "$ROOT/../../claim_repairs/E5/E5_ClaimRepair.lean"
```


