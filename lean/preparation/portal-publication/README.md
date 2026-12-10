# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Removing the purity promise in uniform quantum state certification

## Original statement

    Let $N$ be a positive integer and $v\in(\mathbb{C}^2)^{\otimes N}$ a unit vector. Suppose the probabilities of all labelled outcomes of all uniform measurements determine $vv^\dagger$ uniquely among pure states on the same register. Must they also determine $vv^\dagger$ uniquely among all density matrices on that register? In other words, can the promise that the unknown state is pure always be removed from uniform certification of a pure target?

## Source or original work

    Liang Mao, Yifei Wang, Yingfei Gu, and Chengshu Li, Certifying Quantum States with Uniform Measurements, arXiv:2508.09259v2 (25 May 2026). Supplementary Materials, Conjecture 2, printed page 2 (PDF page 10).

## Definitions and assumptions

    The unknown state $\rho$ is a positive semidefinite matrix of trace one. A pure state has the form $ww^\dagger$ for a unit vector $w$. A uniform measurement applies the same single-qubit unitary $U$ at each site and measures in the computational basis. For $b\in\{0,1\}^N$, the probability of the labelled outcome $b$ is the $b$-th diagonal entry of $U^{\otimes N}\rho(U^{\otimes N})^\dagger$.
    
    In finite-copy terms, use independent, identically prepared copies of $\rho$, and set $F(v,\rho)=\operatorname{tr}(vv^\dagger\rho)$. For either promise class, uniqueness is equivalent to the following guarantee. For each $0<\delta<1$, some $0<\varepsilon<\delta$ and a finite-copy protocol give acceptance probability at least $2/3$ when $F(v,\rho)>1-\varepsilon$ and rejection probability at least $2/3$ when $F(v,\rho)\le 1-\delta$. Both guarantees range over the corresponding promise class. In finite dimension, finitely many measurement effects span all uniform measurement effects. Compactness then separates the target's probabilities from those of states below the rejection cutoff, and empirical frequencies give the finite-copy guarantee. Identical outcome laws give identical transcript laws throughout any finite adaptive protocol with classical randomness.
    
    The linked-cutoff formulation studied in the cited formal refutation takes the fidelity thresholds from Theorem 1. For each $0<\varepsilon<1/(64N^2)$, it asks whether a certifier under the purity promise yields a certifier for all density matrices at the same cutoffs, with completeness when $F(v,\rho)>1-\varepsilon$ and soundness when $F(v,\rho)<1-8N\sqrt{\varepsilon}$. Conjecture 2 itself leaves the relation between the cutoffs unspecified.
    
    The supplement separately asks whether the stabilizer-state promise can be removed (Conjecture 1, PDF page 10). It uses that conjecture in its proposed extension of uniform certification to even-length open-chain graph states (PDF pages 10–11, equations (S18)–(S21)). The main text asks which states are uniformly certifiable (PDF page 5). Restricting Conjecture 2 to graph-state targets gives the question of whether the purity promise can be removed for those targets.
