import ComparatorChallenges.ThreeStateSupercritical

namespace ClaimRepairs.E19

open OAI.ThreeState

/--
Selected regular-tree claim:

For the symmetric three-state channel, reconstruction occurs above
the Kesten-Stigum threshold on every regular b-ary tree with b >= 2.
-/
def RegularSupercriticalClaim : Prop :=
  ∀ (b : ℕ)
    (lam : ℝ) (h : Admissible lam),
      2 ≤ b →
      1 < (b : ℝ) * lam ^ 2 →
        Reconstructs (regularAdvantage b lam h)

/--
Selected Poisson-tree claim:

For the symmetric three-state channel, reconstruction occurs above
the Kesten-Stigum threshold on every observed Poisson tree with
mean d > 1.
-/
def PoissonSupercriticalClaim : Prop :=
  ∀ (d : ℝ) (hd : 1 < d)
    (lam : ℝ) (h : Admissible lam),
      1 < d * lam ^ 2 →
        Reconstructs (poissonAdvantage d hd lam h)

/--
Minimal repaired claim associated with the selected comparator.

This asserts only the supercritical reconstruction direction for
the three-state model on regular and Poisson trees. It does not
assert an exact threshold, subcritical/equality nonreconstruction,
four-state results, or the stochastic-block-model consequence.
-/
def RepairedClaim : Prop :=
  RegularSupercriticalClaim ∧ PoissonSupercriticalClaim

/--
The pinned OpenAI comparator establishes the repaired claim.
-/
theorem repaired_claim_from_pinned_comparator :
    RepairedClaim := by
  constructor

  · intro b lam h hb hcrit
    exact regular_supercritical b hb lam h hcrit

  · intro d hd lam h hcrit
    exact poisson_supercritical d hd lam h hcrit

end ClaimRepairs.E19
