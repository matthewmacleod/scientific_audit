# E11 claim repair: L = RL = BPL

## Broader associated claim

The broader scientific presentation includes both the class-theoretic
derandomization conclusion

    L = RL = BPL

and stronger constructive content concerning an effective compiler from
randomized logarithmic-space machines to deterministic ones, together
with explicit quantitative resource guarantees.

## Selected formal target

The pinned `LogspaceEquality.lean` Comparator states

    L = RL ∧ RL = BPL.

This faithfully expresses the extensional equality of the three
complexity classes in the machine model defined by the Comparator.

It does not separately state an effective compiler or the associated
quantitative running-time/resource guarantees.

## Minimal repaired claim

For the machine model defined by the pinned Comparator,

    L = RL = BPL

extensionally.

The effective compiler and its quantitative guarantees should be treated
as additional claims requiring separate formal support rather than as
content supplied by this Comparator theorem alone.

## Certified relation

`E11_ClaimRepair.lean` imports the exact pinned Comparator and proves:

1. the pinned Comparator theorem supplies the selected formal target;
2. the minimal repaired claim is definitionally equivalent to that
   target;
3. the pinned theorem therefore supplies the repaired claim; and
4. the repaired claim entails the endpoint equality `L = BPL`.

This is an additive claim-repair certificate. It does not modify the
frozen E11 experiment.

The package does **not** assert that an effective compiler or quantitative
derandomization bounds are false, unavailable elsewhere in the source
development, or mathematically unsupported. It certifies only the scope
of the selected Comparator theorem: extensional class equality.

## Frozen source

- Repository: `openai/math`
- Commit: `fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`
- Source: `lean/ComparatorChallenges/LogspaceEquality.lean`
- Vendored source: `openai-math/lean/audit_vendor/ComparatorChallenges/LogspaceEquality.lean`
- SHA-256: `5c9ed4d04a778b61b33693eff64227a9c5b8162bf53c0b3e3938fb505831d817`

The pinned Comparator contains `sorry`. Accordingly, this package
machine-checks the relation between the selected formal target and the
repaired claim relative to the pinned Comparator theorem; it does not
independently re-prove the underlying derandomization result.

## Verification

From `openai-math/lean`:

```
    ROOT="$(pwd)"
    BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

    lake env lean \
      -o "$ROOT/audit_vendor/ComparatorChallenges/LogspaceEquality.olean" \
      "$ROOT/audit_vendor/ComparatorChallenges/LogspaceEquality.lean"

    lake env env \
      LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
      lean "$ROOT/../../claim_repairs/E11/E11_ClaimRepair.lean"
```
