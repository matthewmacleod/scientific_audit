import ComparatorChallenges.MassAction

namespace ClaimRepairs.E5

open OAI.Problem326

/--
The exact proposition proved by the pinned MassAction Comparator.

The epsilon witness occurs after the initial state x0, so the bound may
depend on x0.  This is the pointwise boundedness-and-persistence result,
not the later classwise-uniform permanence claim.
-/
def SelectedFormalTarget : Prop :=
  ∀ (d : ℕ) (N : ReactionNetwork d) (κ : Reaction N → ℝ),
    0 < d → WeaklyReversible N → (∀ e, 0 < κ e) →
    ∀ x0 : Fin d → ℝ, PositiveState x0 →
      ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧
        (∃ x : ℝ → (Fin d → ℝ),
          IsGlobalForwardSolution N κ x0 x) ∧
        ∀ x : ℝ → (Fin d → ℝ),
          IsGlobalForwardSolution N κ x0 x →
          ∀ t : ℝ, 0 ≤ t →
            ∀ i : Fin d, ε ≤ x t i ∧ x t i ≤ ε⁻¹

/--
Minimal repaired scientific claim.

For every positive initial state of a finite weakly reversible
mass-action system with positive rates, there is an initial-state-
dependent reciprocal concentration bound that holds for every global
forward solution for all nonnegative time.

No classwise-uniform epsilon or common absorbing set is asserted.
-/
def RepairedClaim : Prop :=
  ∀ (d : ℕ) (N : ReactionNetwork d) (κ : Reaction N → ℝ),
    0 < d → WeaklyReversible N → (∀ e, 0 < κ e) →
    ∀ x0 : Fin d → ℝ, PositiveState x0 →
      ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧
        (∃ x : ℝ → (Fin d → ℝ),
          IsGlobalForwardSolution N κ x0 x) ∧
        ∀ x : ℝ → (Fin d → ℝ),
          IsGlobalForwardSolution N κ x0 x →
          ∀ t : ℝ, 0 ≤ t →
            ∀ i : Fin d, ε ≤ x t i ∧ x t i ≤ ε⁻¹

/--
The pinned OpenAI Comparator theorem supplies the selected formal target.
-/
theorem selected_target_from_pinned_main_result :
    SelectedFormalTarget := by
  exact OAI.Problem326.global_bounded_persistent_solution

/--
The repaired claim is an exact restatement of the selected formal target.
-/
theorem repaired_claim_iff_selected_target :
    RepairedClaim ↔ SelectedFormalTarget := by
  rfl

/--
The pinned Comparator therefore supplies the repaired claim.
-/
theorem repaired_claim : RepairedClaim := by
  change SelectedFormalTarget
  exact selected_target_from_pinned_main_result

end ClaimRepairs.E5
