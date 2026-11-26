import ComparatorChallenges.HyperbolicCones

namespace ClaimRepairs.E12

open OAI.Paper256

/--
The exact representation statement selected by the pinned comparator:
the cone is not the PSD region of any linear pencil in its original
ambient coordinates.
-/
def SelectedFormalTarget : Prop :=
  ∀ (N : ℕ),
    0 < N →
      ∀ L : Ambient →ₗ[ℝ] Sym N,
        cone ≠
          {x | (L x : Mat N ℝ).PosSemidef}

/--
A direct spectrahedral representation of the pinned cone in the
original ambient coordinates.
-/
def HasDirectSpectrahedralRepresentation : Prop :=
  ∃ N : ℕ,
    0 < N ∧
      ∃ L : Ambient →ₗ[ℝ] Sym N,
        cone =
          {x | (L x : Mat N ℝ).PosSemidef}

/--
Minimal repaired claim:

The explicit hyperbolicity cone formalized by the comparator is
not spectrahedral in its original coordinates.
-/
def RepairedClaim : Prop :=
  ¬ HasDirectSpectrahedralRepresentation

/--
The pinned OpenAI theorem supplies the selected formal target.
-/
theorem selected_target_from_pinned_main_result :
    SelectedFormalTarget := by
  exact main_result.2.2.2.2.2

/--
The repaired scientific claim is exactly equivalent to the selected
formal target.
-/
theorem repaired_claim_iff_selected_target :
    RepairedClaim ↔ SelectedFormalTarget := by
  constructor

  · intro hRepair N hN L hEq
    apply hRepair
    exact ⟨N, hN, L, hEq⟩

  · intro hTarget hDirect
    rcases hDirect with ⟨N, hN, L, hEq⟩
    exact hTarget N hN L hEq

/--
Therefore the pinned comparator certifies the repaired claim.
-/
theorem repaired_claim :
    RepairedClaim := by
  exact
    repaired_claim_iff_selected_target.mpr
      selected_target_from_pinned_main_result

end ClaimRepairs.E12
