import Mathlib.Computability.Halting

namespace ScientificAudit.E11B

def Correct {α : Type} (P : α → Prop) (x : α) (b : Bool) : Prop :=
  P x ↔ b = true

theorem pointwise_correct_witness_exists
    {α : Type}
    (P : α → Prop) :
    ∀ x, ∃ b : Bool, Correct P x b := by
  intro x
  classical
  by_cases h : P x
  · refine ⟨true, ?_⟩
    simp [Correct, h]
  · refine ⟨false, ?_⟩
    simp [Correct, h]

theorem no_computable_uniform_selector
    {α : Type} [Primcodable α]
    (P : α → Prop)
    (hP : ¬ ComputablePred P) :
    ¬ ∃ f : α → Bool,
        Computable f ∧
        ∀ x, Correct P x (f x) := by
  rintro ⟨f, hf, hcorrect⟩
  apply hP
  rw [ComputablePred.computable_iff]
  refine ⟨f, hf, ?_⟩
  funext x
  apply propext
  exact hcorrect x

def HaltsOnZero (c : Nat.Partrec.Code) : Prop :=
  (c.eval 0).Dom

theorem halting_separation :
    (∀ c : Nat.Partrec.Code,
      ∃ b : Bool, Correct HaltsOnZero c b) ∧
    ¬ ∃ f : Nat.Partrec.Code → Bool,
        Computable f ∧
        ∀ c, Correct HaltsOnZero c (f c) := by
  constructor
  · exact pointwise_correct_witness_exists HaltsOnZero
  · apply no_computable_uniform_selector HaltsOnZero
    simpa [HaltsOnZero] using
      (ComputablePred.halting_problem 0)

#print axioms ScientificAudit.E11B.pointwise_correct_witness_exists
#print axioms ScientificAudit.E11B.no_computable_uniform_selector
#print axioms ScientificAudit.E11B.halting_separation

end ScientificAudit.E11B
