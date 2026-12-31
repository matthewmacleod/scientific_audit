# Scientific Audit of OpenAI Results

We test various results from [Working with academic communities to build scientific understanding](https://openai.com/index/building-scientific-understanding-with-academic-communities/)

This repo audits whether formalized scientific results support the human-facing claims associated with them. We distinguish semantic equivalence, one-way entailment, and weaker or stronger formalizations using SemantEq-Eval and SemantEq-ProofAudit.

Paper describing this work: [aixiv.online/abs/2612.13824](https://aixiv.online/abs/2612.13824)


We use the [SemantEq](https://arxiv.org/abs/2610.32919) approach to determining these probes.

## Experiments

The audit experiments are documented individually in [`experiments/`](experiments/README.md).

- [E1 — Kakeya](experiments/E1-Kakeya.md)
- [E2 — MUB](experiments/E2-MUB.md)
- [E3 — Elliott](experiments/E3-Elliott.md)
- [E4 — Reconstruction](experiments/E4-Reconstruction.md)
- [E5 — Mass Action](experiments/E5-Mass-Action.md)
- [E6 — Borsuk](experiments/E6-Borsuk.md)
- [E7 — Pi Irrationality Exponent](experiments/E7-Pi-Irrationality-Exponent.md)
- [E8 — Weak Mixing](experiments/E8-Weak-Mixing.md)
- [E9 — Heilbronn](experiments/E9-Heilbronn.md)
- [E10 — Stable Coordinate](experiments/E10-Stable-Coordinate.md)
- [E11 — L/RL BPL](experiments/E11-L-RL-BPL.md)
- [E12 — Hyperbolicity Cones](experiments/E12-Hyperbolicity-Cones.md)
- [E13 — Riesz BPLI](experiments/E13-Riesz-BPLI.md)
- [E14 — ETH](experiments/E14-ETH.md)
- [E15 — Shelah](experiments/E15-Shelah.md)
- [E16 — Single Fold](experiments/E16-SingleFold.md)
- [E17 — Normalization](experiments/E17-Normalization.md)
- [E18 — Random SAT](experiments/E18-Random-SAT.md)
- [E19 — Reconstruction](experiments/E19-Reconstruction.md)
- [E20 — QAC Parity](experiments/E20-QAC-Parity.md)


See the [experiment index](experiments/README.md) for current results, status, and cross-experiment notes.
