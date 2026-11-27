import ComparatorChallenges.LogspaceEquality

namespace ClaimRepairs.E11

open OAI.ExactDerandomization

/--
The exact proposition proved by the pinned LogspaceEquality Comparator.

This is an extensional equality of complexity classes.  It does not
itself state an effective compiler from randomized machines to
deterministic machines or quantitative resource bounds for such a
compiler.
-/
def SelectedFormalTarget : Prop :=
  L = RL ∧ RL = BPL

/--
Minimal repaired scientific claim.

For the machine model defined by the pinned Comparator, deterministic
logarithmic space, randomized logarithmic space, and bounded-error
probabilistic logarithmic space coincide extensionally:

    L = RL = BPL.

The stronger effective-compiler and explicit resource-bound claims are
not included in this repaired claim.
-/
def RepairedClaim : Prop :=
  L = RL ∧ RL = BPL

/--
The pinned OpenAI Comparator theorem supplies the selected formal target.
-/
theorem selected_target_from_pinned_main_result :
    SelectedFormalTarget := by
  exact OAI.ExactDerandomization.exact_logarithmic_space_derandomization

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

/--
A useful extensional consequence: the two endpoint classes coincide.
-/
theorem repaired_claim_implies_L_eq_BPL :
    L = BPL := by
  rcases repaired_claim with ⟨hLRL, hRLBPL⟩
  exact hLRL.trans hRLBPL

end ClaimRepairs.E11
