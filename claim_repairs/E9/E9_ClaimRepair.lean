import ComparatorChallenges.HeilbronnTriangle

namespace ClaimRepairs.E9

open OAI.Problem355

/--
Minimal repaired claim:

There is a positive power improvement in the Heilbronn lower bound
along an unbounded sequence of numbers of points.
-/
def RepairedClaim : Prop :=
  0 < heilbronnExponent ∧
    ∃ n : ℕ → ℕ,
      ∃ P : ℕ → Finset Point,
        Filter.Tendsto n Filter.atTop Filter.atTop ∧
          ∀ j : ℕ,
            3 ≤ n j ∧
            (P j).card = n j ∧
            pointsInUnitSquare (P j) ∧
            triangleAreasAtLeast
              (P j)
              (Real.rpow
                (n j : ℝ)
                (-2 + heilbronnExponent))

/--
The pinned OpenAI comparator establishes exactly the repaired claim.
-/
theorem repaired_claim_from_pinned_comparator :
    RepairedClaim := by
  exact heilbronn_power_lower_bound

end ClaimRepairs.E9
