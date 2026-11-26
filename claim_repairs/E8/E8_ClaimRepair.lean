import ComparatorChallenges.IrrationalTriangleBilliard

namespace ClaimRepairs.E8

open MeasureTheory Set
open scoped ENNReal symmDiff
open OAI.TriangularBilliards

/--
Minimal repaired claim associated with the pinned comparator:
ordinary ergodicity of the billiard flow.
-/
def RepairedClaim
    (Q : Triangle) : Prop :=
  ∀ A : Set Phase,
    MeasurableSet A →
      (∀ t : ℝ,
        phaseMeasure Q
          (((billiardFlow Q t) ⁻¹' A) ∆ A) = 0) →
      phaseMeasure Q A = 0 ∨
        phaseMeasure Q A = 1

/--
The selected comparator target contains the repaired claim.
-/
theorem selected_target_implies_repaired_claim
    (Q : Triangle)
    (h : MainConclusion Q) :
    RepairedClaim Q := by

  unfold MainConclusion at h
  exact h.2.2.2.2.2

/--
The pinned OpenAI theorem establishes the repaired claim for
triangles having an irrational angle.
-/
theorem repaired_claim_from_pinned_comparator
    (Q : Triangle)
    (hQ : Q.HasIrrationalAngle) :
    RepairedClaim Q := by

  exact
    selected_target_implies_repaired_claim
      Q
      (irrational_triangle_billiard Q hQ)

end ClaimRepairs.E8
