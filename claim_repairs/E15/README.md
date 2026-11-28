# E15 claim repair: Shelah family provenance / CH obstruction

## Association under audit

The broader result family contains both an eventual-categoricity result
and a distinct prescribed-threshold obstruction under the Continuum
Hypothesis.

The selected Lean target should not be described as formalizing the
separate eventual-categoricity result.

## Selected formal target

The pinned `CHObstruction.lean` Comparator states that, assuming CH,
there exists a countable-language abstract elementary class with
Löwenheim-Skolem number aleph_0 such that:

- the specified `endpoint` equals `hanf aleph_0`;
- the class has two nonisomorphic models at that endpoint; and
- the class is categorical at every cardinal at or above
  `tailThreshold`.

This is the CH-obstruction theorem selected for formalization.

## Minimal repaired claim

Associate the selected target with the prescribed-threshold obstruction
under the Continuum Hypothesis rather than with the separate
eventual-categoricity theorem.

Within this CH-obstruction scope, the selected target is faithful. The
repair is therefore primarily one of result-family provenance, not a
weakening of the formal proposition.

## Certified relation

`E15_ClaimRepair.lean` imports the exact pinned Comparator and proves:

1. `OAI.CHObstruction.main` supplies the selected formal target;
2. the repaired CH-obstruction claim is definitionally equivalent to
   that target; and
3. the pinned theorem therefore supplies the repaired claim.

The machine-checkable certificate concerns the mathematical content of
the selected target. The provenance statement identifying which member
of the broader research family the theorem belongs to is documented
here rather than encoded as a mathematical proposition in Lean.

This is an additive claim-repair certificate. It does not modify the
frozen E15 experiment.

## Frozen source

- Repository: `openai/math`
- Commit: `fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`
- Source: `lean/ComparatorChallenges/CHObstruction.lean`
- Vendored source: `openai-math/lean/audit_vendor/ComparatorChallenges/CHObstruction.lean`
- SHA-256: `b58c11900fa0d3873614f086562b2d46acd5f8d47e67b7d79a1220a274ed9b3b`

The pinned Comparator contains `sorry`. Accordingly, this package
machine-checks the relation between the selected formal target and the
repaired claim relative to the pinned Comparator theorem; it does not
independently re-prove the underlying CH-obstruction result.

## Verification

From `openai-math/lean`:

```
    ROOT="$(pwd)"
    BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"

    lake env lean \
      -o "$ROOT/audit_vendor/ComparatorChallenges/CHObstruction.olean" \
      "$ROOT/audit_vendor/ComparatorChallenges/CHObstruction.lean"

    lake env env \
      LEAN_PATH="$ROOT/audit_vendor:$BASE_LEAN_PATH" \
      lean "$ROOT/../../claim_repairs/E15/E15_ClaimRepair.lean"
```
