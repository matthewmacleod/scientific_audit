import ComparatorChallenges.SATVariance

namespace ClaimRepairs.E18

open MeasureTheory ProbabilityTheory
open OAI.RandomKSAT

/--
Minimal repaired claim for the k = 3 hitting-time variance result:

* an O(n log n) upper bound; and
* an eventual positive linear lower bound.

This does not assert a linear O(n) upper bound.
-/
def RepairedClaim : Prop :=
  (∃ C : ℝ, 0 ≤ C ∧
    ∀ n : ℕ, 3 ≤ n →
      variance (H : Stream n 3 → ℝ) (streamLaw n 3)
        ≤ C * n * Real.log (Real.exp 1 * n)) ∧
  (∃ c : ℝ, 0 < c ∧
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 3 ≤ n →
      c * n ≤
        variance (H : Stream n 3 → ℝ) (streamLaw n 3))

/--
The pinned OpenAI comparator establishes the repaired k = 3 claim.
-/
theorem repaired_claim_from_pinned_comparator :
    RepairedClaim := by
  have h :=
    OAI.RandomKSAT.variance_main 3 (by norm_num)

  rcases h with ⟨hUpper, _hCappedUpper, hLower⟩
  rcases hLower with
    ⟨c, hc, hUncappedLower, _hCappedLower⟩

  refine ⟨?_, ⟨c, hc, hUncappedLower⟩⟩

  rcases hUpper with ⟨C, hC, hUpper⟩
  refine ⟨C, hC, ?_⟩

  intro n hn

  have hBound := hUpper n hn

  simpa [ell] using hBound

end ClaimRepairs.E18
