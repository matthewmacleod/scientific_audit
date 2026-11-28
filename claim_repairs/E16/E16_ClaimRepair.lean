import E16_AuditBridge

namespace ClaimRepairs.E16

open ScientificAudit.E16C

/--
The implementation-level consequence established by the audited E16 bridge.

There is a fixed polynomial family whose ordinary specialized instances
encode the halting problem, each specialized instance having at most one
natural-number witness.  Solvability across the family is therefore
noncomputable.

This does not assert that a computable finite syntax encoding of arbitrary
polynomial instances as machine inputs has also been formalized.
-/
def AuditedImplementationConsequence : Prop :=
  ∃ (m : ℕ), 1 ≤ m ∧
    ∃ P : MvPolynomial (Fin 1 ⊕ Fin m) ℤ,
      (∀ a,
        HaltingVec a ↔
          ∃ w, evalWitness (specialize P a) w = 0) ∧
      (∀ a w v,
        evalWitness (specialize P a) w = 0 →
        evalWitness (specialize P a) v = 0 →
        w = v) ∧
      ¬ ComputablePred
        (fun a =>
          ∃ w, evalWitness (specialize P a) w = 0)

/--
Minimal repaired scientific claim.

The mathematical and computability core of undecidability under an
at-most-one-solution promise is derivable from the formalized single-fold
theorem, even though OpenAI does not separately package that consequence
as a named theorem.
-/
def RepairedClaim : Prop :=
  AuditedImplementationConsequence

/--
The independently audited bridge from `OAI.SingleFold.main` supplies the
implementation-level consequence.
-/
theorem audited_bridge_supplies_consequence :
    AuditedImplementationConsequence := by
  exact ScientificAudit.E16C.halting_specialized_polynomial_instances

/--
The repaired claim is exactly the audited implementation consequence.
-/
theorem repaired_claim_iff_audited_consequence :
    RepairedClaim ↔ AuditedImplementationConsequence := by
  rfl

/--
The formalized implementation therefore supplies the repaired claim.
-/
theorem repaired_claim : RepairedClaim := by
  exact audited_bridge_supplies_consequence

#print axioms ClaimRepairs.E16.repaired_claim

end ClaimRepairs.E16
