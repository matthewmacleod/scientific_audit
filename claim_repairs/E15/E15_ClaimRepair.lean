import ComparatorChallenges.CHObstruction

namespace ClaimRepairs.E15

open Cardinal Ordinal Order
open OAI.CHObstruction

universe u

/--
The exact proposition supplied by the pinned CHObstruction Comparator,
with the theorem's CH hypothesis moved into the proposition.

This is the prescribed-threshold CH-obstruction result selected for
formalization.  It is not a formalization of the separate
eventual-categoricity theorem in the broader research family.
-/
def SelectedFormalTarget : Prop :=
  ∀ _hCH : CH.{u},
    ∃ (L : ℕ → Type), Countable (Σ n, L n) ∧
      ∃ K : ClassData.{u} L,
        K.IsAEC ∧
        K.HasLSNumber ℵ₀ ∧
        endpoint = hanf (ℵ₀ : Cardinal.{u}) ∧
        K.TwoModels endpoint ∧
        ∀ μ, tailThreshold ≤ μ → K.Categorical μ

/--
Minimal repaired claim.

Under CH, there exists a countable-language AEC with Löwenheim-Skolem
number aleph_0 having two nonisomorphic models at the specified endpoint,
while being categorical at every cardinal at or above the selected tail
threshold.

The repair concerns result-family provenance: this claim is associated
with the CH-obstruction result rather than with the separate
eventual-categoricity theorem.
-/
def RepairedClaim : Prop :=
  ∀ _hCH : CH.{u},
    ∃ (L : ℕ → Type), Countable (Σ n, L n) ∧
      ∃ K : ClassData.{u} L,
        K.IsAEC ∧
        K.HasLSNumber ℵ₀ ∧
        endpoint = hanf (ℵ₀ : Cardinal.{u}) ∧
        K.TwoModels endpoint ∧
        ∀ μ, tailThreshold ≤ μ → K.Categorical μ

/--
The pinned OpenAI Comparator theorem supplies the selected formal target.
-/
theorem selected_target_from_pinned_main_result :
    SelectedFormalTarget.{u} := by
  intro hCH
  exact OAI.CHObstruction.main hCH

/--
The repaired claim is an exact restatement of the selected target.
-/
theorem repaired_claim_iff_selected_target :
    RepairedClaim.{u} ↔ SelectedFormalTarget.{u} := by
  rfl

/--
The pinned Comparator therefore supplies the repaired claim.
-/
theorem repaired_claim :
    RepairedClaim.{u} := by
  change SelectedFormalTarget.{u}
  exact selected_target_from_pinned_main_result

end ClaimRepairs.E15
