# Claim Repair Certificates

This directory contains additive, machine-checked certificates for the
minimal claim repairs identified in Appendix C of the semantic-audit paper.

The original experiment artifacts are treated as frozen evidence and are not
modified by these certificates. Repair files may import or reference existing
formal artifacts, but each repair is recorded separately.

A repair certificate records:

1. the scientific claim or claim association under audit;
2. the selected formal target or implementation-level theorem;
3. the minimal repaired claim;
4. the precise certified relation.

Depending on the experiment, the certified relation may be:

- repaired claim ↔ selected target;
- assumptions → (repaired claim ↔ selected target);
- selected target → repaired common consequence;
- implementation → repaired claim.

The purpose is not to force every audit into equivalence. It is to verify the
specific semantic relationship asserted by the proposed repair.

Inventory:
```text
E5   quantifier/uniformity repair
E8   property-strength / provenance repair
E9   asymptotic-domain repair
E11  constructive-content boundary
E12  representation-strength repair
E14  common-consequence cross-formalization repair
E15  provenance repair
E16  implementation-derived consequence repair
E18  quantitative-rate repair
E19  directional/scope repair
```
