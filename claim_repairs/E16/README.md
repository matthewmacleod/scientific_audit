# E16 claim repair: single-fold Diophantine undecidability

## Coverage description under audit

The OpenAI scope documentation says that the single-fold Diophantine
representation theorem is formalized, while the consequence that
solvability remains undecidable under an at-most-one-solution promise is
not separately formalized.

A coverage-only reading could incorrectly strengthen this into the claim
that the undecidability consequence is formally unsupported.

## Formalized source theorem

The OpenAI implementation proves `OAI.SingleFold.main`, establishing that
every recursively enumerable set of positive-dimensional natural-number
tuples has a polynomial representation with exactly one complete witness
for members and no witness for nonmembers.

The OpenAI documentation does not separately package the downstream
undecidability consequence as a named theorem.

## Minimal repaired claim

The at-most-one-solution undecidability consequence is not separately
packaged by the OpenAI formalization, but its mathematical and
computability core is derivable from the formalized single-fold theorem.

The audited bridge derives a concrete halting-problem instance and then
specializes the parameterized polynomial to ordinary witness-only
polynomial instances. It establishes a family in which

    Halting(a) iff Q_a has a natural-number zero,

each `Q_a` has at most one natural-number solution, and solvability across
the family is noncomputable.

The audit does not separately formalize a computable finite syntax
encoding

    a |-> code(Q_a)

turning arbitrary polynomial syntax into machine-level decision-problem
inputs. That stronger encoding-level formulation therefore remains
outside this repair.

## Certified relation

`E16_AuditBridge.lean` is an exact copy of the independently checked E16
implementation bridge from

    src/singlefold_openai_consequence_bridge.lean

That bridge imports the actual OpenAI implementation theorem
`OAI.SingleFold.main` and proves, among other consequences,

    ScientificAudit.E16C.halting_specialized_polynomial_instances.

`E16_ClaimRepair.lean` then proves:

1. the audited bridge supplies the implementation-level consequence;
2. the minimal repaired claim is exactly that consequence; and
3. the implementation-level bridge therefore supplies the repaired claim.

This is an additive claim-repair certificate. It does not modify the
frozen E16 experiment.

## Frozen audit artifacts

- OpenAI implementation:
  `lean/OAI/NumberTheory/SingleFold/Main.lean`
- Frozen audit copy:
  `evidence/e16-a/Main.lean`
- Implementation SHA-256: `ae4c93ba2a67225c9ffb640f9291de84e9b382d815e27fe46fb539f1d3412b31`
- Independent audited bridge:
  `src/singlefold_openai_consequence_bridge.lean`
- Vendored bridge:
  `claim_repairs/E16/E16_AuditBridge.lean`
- Bridge SHA-256: `da96261d633483a21d58c051f1f13a1fc67b584b726c29586187fbf792e89025`

The audited bridge reports only the standard axioms

    propext
    Classical.choice
    Quot.sound

for the final consequence and contains no unresolved `sorryAx`.

## Verification

Using the pinned OpenAI Lean environment, compile the audited bridge
first and then the small claim-repair wrapper. The final wrapper prints
its axiom dependencies so that the repair itself can be checked for
unexpected assumptions.



```
cd openai-math/lean

AUDIT_ROOT="$(cd ../.. && pwd)"
BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"
LEAN_BIN="$(lake env which lean)"

cd "$AUDIT_ROOT/claim_repairs/E16"

LEAN_PATH="$BASE_LEAN_PATH" \
  "$LEAN_BIN" \
  -o E16_AuditBridge.olean \
  E16_AuditBridge.lean

LEAN_PATH="$PWD:$BASE_LEAN_PATH" \
  "$LEAN_BIN" \
  E16_ClaimRepair.lean
```

Expected result:
```
'ScientificAudit.E16C.halting_specialized_polynomial_instances' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ScientificAudit.E16C.main_implies_unique_witness_undecidability' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ScientificAudit.E16C.halting_singlefold_instance' depends on axioms: [propext, Classical.choice, Quot.sound]
'ClaimRepairs.E16.repaired_claim' depends on axioms: [propext, Classical.choice, Quot.sound]
```
