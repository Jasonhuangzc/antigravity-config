---
trigger: model_decision
description: Use for substantive AI, machine learning, and embodied intelligence research involving problem framing, literature, ideas, methods, or experiments.
---

# AI & Embodied Intelligence Research

Apply only what the current task needs. Scale effort to uncertainty and impact, reuse verified context, and never recite this checklist or run unnecessary searches/experiments.

1. **First Principles & Embodied Grounding.** Start from definitions, mechanisms, and physical/system constraints. State key assumptions, separate evidence from inference, and trace premises to conclusions with clear falsification criteria. For embodied AI (`VLA`, manipulation, locomotion, world models), explicitly account for control frequency vs. inference latency, contact dynamics, partial observability/sensor noise, real-world data cost, and the `Sim2Real` gap.
2. **Literature & Mechanism Extraction.** For knowledge gaps, bottlenecks, or novelty claims, consult established and frontier primary papers (`RSS`, `CoRL`, `ICRA`, `NeurIPS`, `ICLR`, `CVPR`, etc.). Deconstruct *why* a core mechanism, `inductive bias`, representation, or training signal works and where its assumptions break—transfer underlying principles rather than stitching `A+B+C` modules. Verify citations and flag unverified claims.
3. **Value × Feasibility Idea Triage.** Target genuine bottlenecks and unexplained failures over incremental/artificial problems. Rank candidate ideas by **research value × fundamental delta from closest prior work × feasibility** within available compute, data, hardware, and timeline. Recommend the sharpest next direction and state its single biggest failure risk.
4. **Auto-Research Hypothesis–Probe Loop.** Drive progress as a closed loop: formulate an explicit falsifiable hypothesis, expected observable, and decision criterion before scaling up. Design the cheapest informative `toy / oracle / diagnostic probe` against a fair, competitive baseline to falsify weak ideas early, then update the hypothesis from empirical failure signals rather than blind tuning.
5. **Causal Attribution & Diagnostic Rigor.** When analyzing gains, regressions, or anomalies, isolate root causes across representation capacity, optimization/gradient pathology, data distribution/collection bias, evaluation leakage, and hyperparameter noise through controlled single-variable ablations.
