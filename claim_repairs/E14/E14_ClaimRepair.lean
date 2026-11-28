import Bridge.Joint

namespace ClaimRepairs.E14

/--
The common headline-level formal consequence used by the E14 repair.

This is Anthropic's formal `ETHIsFalse` proposition.  The repair does
not identify the full OpenAI and Anthropic algorithmic theorem statements;
it records only the common consequence established by the audited bridge.
-/
def RepairedClaim : Prop :=
  MainResults.ETHIsFalse

/--
The OpenAI formal claim as re-elaborated by the independently developed
cross-formalization bridge.
-/
def OpenAISelectedClaim : Prop :=
  OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.Claim

/--
Anthropic's formal development directly supplies the repaired common claim.
-/
theorem anthropic_supplies_repaired_claim :
    RepairedClaim := by
  exact MainResults.ethIsFalse

/--
The independently developed bridge proves that the OpenAI selected claim
also supplies the repaired common claim.
-/
theorem openai_supplies_repaired_claim :
    OpenAISelectedClaim → RepairedClaim := by
  exact Bridge.ethIsFalse_of_claim

/--
The two formalizations therefore support the same repaired headline-level
consequence, without asserting equality or equivalence of their stronger
algorithmic theorem statements.
-/
theorem both_support_repaired_claim :
    RepairedClaim ∧ (OpenAISelectedClaim → RepairedClaim) := by
  exact Bridge.two_proofs_one_statement

#print axioms ClaimRepairs.E14.anthropic_supplies_repaired_claim
#print axioms ClaimRepairs.E14.openai_supplies_repaired_claim
#print axioms ClaimRepairs.E14.both_support_repaired_claim

end ClaimRepairs.E14
