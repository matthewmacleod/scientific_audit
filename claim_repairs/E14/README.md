# E14 claim repair: Exponential Time Hypothesis cross-formalization

## Association under audit

E14 compares independently developed OpenAI and Anthropic formalizations
of the 2026 ETH result.

The two developments should not be described as having identical full
theorem-level strength.

The audit identified several differences:

- Anthropic's theorem uses a uniform-machine quantifier structure,
  whereas the selected OpenAI statement permits a machine to depend on
  the fixed clause width k;
- Anthropic's formalized quantitative rate is sharper in the audited
  n-dependence; and
- exact counting contains more output information than the corresponding
  SAT-decision consequence.

These distinctions do not prevent the two developments from supporting
the same central scientific conclusion.

## Minimal repaired claim

Retain the common headline-level conclusion that ETH is false, while
keeping the stronger formalization boundaries distinct.

For the formal target used by the cross-formalization bridge, the common
claim is Anthropic's

    MainResults.ETHIsFalse.

The independently developed bridge proves

    OpenAI selected claim -> MainResults.ETHIsFalse,

while Anthropic's own development proves

    MainResults.ETHIsFalse.

The repair therefore does **not** claim that the complete OpenAI and
Anthropic algorithmic theorem statements are equivalent.

## Certified relation

`E14_ClaimRepair.lean` imports the independently developed ETH bridge and
proves:

1. Anthropic's theorem supplies the repaired common claim;
2. the OpenAI selected claim implies the same repaired common claim; and
3. the two developments therefore support one common headline-level
   consequence.

The separate E14 audit artifacts remain the evidence for the differences
in machine uniformity, quantitative rate, and exact counting versus
decision. This repair does not collapse those stronger statements into
an equivalence.

## Cross-formalization bridge

Repository:

    https://github.com/TSavo/eth-bridge

Repair pin:

    34f9ca204bed7fa6c595e56966773726e98dd3fd

Relevant declarations:

    Bridge.ethIsFalse_of_claim
    Bridge.two_proofs_one_statement

At this revision the bridge re-elaborates the OpenAI Comparator statement
inside Anthropic's Lean/Mathlib environment and proves that the OpenAI
claim implies Anthropic's `MainResults.ETHIsFalse`.

## Anthropic source

Repository:

    https://github.com/anthropics/formal-math

Commit:

    16a5ce41304fcdaea4e0be7c132e1c361dc26da5

This is the Anthropic revision recorded by the frozen E14 experiment.

## Provenance qualification

The frozen E14 experiment recorded the Anthropic source revision and the
successful bridge build, but did not record the exact `eth-bridge` git
revision used in that original run.

Accordingly, this additive repair package explicitly pins the bridge at

    34f9ca204bed7fa6c595e56966773726e98dd3fd

for reproducibility. It does not claim that this SHA is byte-for-byte
identical to the unrecorded bridge checkout used in the original
November 2 audit run.

This distinction does not alter the frozen E14 result; it closes the
provenance boundary for the additive repair artifact.

## Lean-version qualification

The bridge re-elaborates the OpenAI statement in Anthropic's Lean
environment. The bridge theorem itself is kernel-checked there, but
composition with OpenAI's original proof crosses the Lean/Mathlib version
boundary rather than occurring as one proof term in a single kernel
environment.

This is the same qualification recorded by the E14 audit.

## Verification

The repair is checked in the pinned Anthropic environment after installing
the pinned `eth-bridge` source as a `Bridge` Lean library.

The expected axiom closure is:

    propext
    Classical.choice
    Quot.sound

with no unresolved `sorryAx`.

To run:

```
cd ..

rm -rf e14-anthropic-repair e14-eth-bridge-repair

git clone https://github.com/anthropics/formal-math.git e14-anthropic-repair
git -C e14-anthropic-repair checkout \
  16a5ce41304fcdaea4e0be7c132e1c361dc26da5

git clone https://github.com/TSavo/eth-bridge.git e14-eth-bridge-repair
git -C e14-eth-bridge-repair checkout \
  34f9ca204bed7fa6c595e56966773726e98dd3fd

echo "Anthropic:"
git -C e14-anthropic-repair rev-parse HEAD

echo "ETH bridge:"
git -C e14-eth-bridge-repair rev-parse HEAD

cd e14-anthropic-repair/eth

cp -R ../../e14-eth-bridge-repair/bridge ./bridge

grep -q 'name = "Bridge"' lakefile.toml || cat >> lakefile.toml <<'EOF'

[[lean_lib]]
name = "Bridge"
srcDir = "bridge"
globs = ["Bridge.+"]
EOF

lake exe cache get
lake build Bridge 2>&1 | tee bridge-build.log
../../e14-eth-bridge-repair/instrument.sh bridge-build.log

cp ../../scientific_audit/claim_repairs/E14/E14_ClaimRepair.lean \
  bridge/Bridge/E14_ClaimRepair.lean

lake env lean bridge/Bridge/E14_ClaimRepair.lean
```

should produce:

```
lake env lean bridge/Bridge/E14_ClaimRepair.lean
'ClaimRepairs.E14.anthropic_supplies_repaired_claim' depends on axioms: [propext, Classical.choice, Quot.sound]
'ClaimRepairs.E14.openai_supplies_repaired_claim' depends on axioms: [propext, Classical.choice, Quot.sound]
'ClaimRepairs.E14.both_support_repaired_claim' depends on axioms: [propext, Classical.choice, Quot.sound]
```
