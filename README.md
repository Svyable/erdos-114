# Erdős 114 — Lemniscate Gap Scope

## Statement (one line)

For monic $p : \mathbb{C}[X]$ of degree $n \ge 1$, is the length (1-dim Hausdorff measure) of the lemniscate $\{z : |p(z)| = 1\}$ maximised at $p(z) = z^n - 1$?

Upstream: `google-deepmind/formal-conjectures`, `FormalConjectures/ErdosProblems/114.lean` (92 lines; local copy `upstream-114.lean`).

## Status of the variants (upstream file)

| Variant | Status |
|---|---|
| `erdos_114` (all n) | Open, `sorry` |
| `large_n` (Tao 2025) | Solved in the literature, `sorry` in Lean |
| `two` (Eremenko–Hayman 1999, n = 2) | Solved in the literature, `sorry` in Lean |
| `one` (n = 1, textbook) | **Proof present in the file, no `sorry`** — needs a build check to confirm it elaborates |

## Tao's N₀ — existential, effectively computable, NOT explicit

Tao, *The maximal length of the Erdős–Herzog–Piranian lemniscate in high degree*, arXiv:2512.12455 (Dec 2025, v2, 56 pp). Theorem 1.1:

- (i) $\ell \le 2n + O(\sqrt n)$; (ii) $\ell \le 2n + O(1)$; (iii) $\ell \le 2n + 4\log 2 + o(1)$;
- (iv) for all $n \ge n_0$ (some unspecified $n_0$), $\ell(p) \le \ell(z^n-1)$, with equality exactly for $(z-z_0)^n - e^{i\theta}$.

Remark 1.3: all implied constants are **effectively computable**, so full resolution "reduces to an explicitly bounded number of degrees" — but **the paper states no numeric bound**. $n_0$ is existential in print. Extracting an explicit $n_0$ means computing constants through the 56-page stability/perturbation analysis (dispersion $\|p\|_1 = \sum |\zeta|$ of critical points, origin repulsion $\|p\|_0 = n|1+p(0)|^{1/n}$, quasiconformal tools, Riemann–Hurwitz counting).

## The exact open gap

The finite middle range $n \in [3, n_0]$: $n = 1$ is textbook, $n = 2$ is Eremenko–Hayman, $n \ge n_0$ is Tao. Everything in between is open in the literature — but finite, *once* $n_0$ is made explicit.

Note: the erdosproblems.com/114 forum thread (unverified comments) records a "small-degree certificate" for $1 \le n \le 14$ via Rust + `inari` IEEE-1788 interval certificates (Zenodo 10.5281/zenodo.20087919; github.com/MendozaLab/erdos-experiments, release v3.1.0), plus a cubic-case manuscript (Zenodo 10.5281/zenodo.20318611). These are computational certificates, NOT Lean proofs, and the thread itself documents a bug in the n = 13 row that had to be re-run. Treat as a lead to independently replay, not as a result. If $n_0$ turns out to be $\le 14$, the gap is already (computationally) closed modulo replay; if $n_0$ is larger, the certificate needs extending to $[15, n_0]$.

## Attack ranking

1. **(a) n = 1 — first shippable piece.** The proof is already written in the upstream file (monic linear $p = X + c$; lemniscate is a translate of the unit circle; translations preserve Hausdorff measure via `IsometryEquiv.hausdorffMeasure_preimage`). Next step: build-check it in the fc environment; if it elaborates, open the upstream PR removing the gap for `one`. Cost: hours.
2. **(b) n = 2 — formalize Eremenko–Hayman.** The $d = 2$ extremal is the Bernoulli lemniscate (length $\approx 7.416$), via the remark after Lemma 5: some extremal polynomial has connected $E(p)$ containing all critical points. Formalizing needs the extremal-existence machinery (Lemmas 4–6: continuity of length in coefficients, existence of a maximizer, connectedness + critical points in $E(p)$) — none of it is in Mathlib, and the analytic core (logarithmic capacity, Cartan's lemma, convex-hull perimeter $\alpha_0 < 9.173$) is missing wholesale. Cost: months; first lemma: existence of a length-maximizing monic polynomial of degree $d$.
3. **(c) Middle range $[3, n_0]$ — NOT YET as a Lean project.** Two sub-tasks, in order: (i) extract an explicit $n_0$ from Tao's proof (written maths, large); (ii) close each $n$ in $[3, n_0]$ — either by a uniform argument (none known) or by per-$n$ certificates (interval arithmetic, reproducible computation, à la the MendozaLab n ≤ 14 certificate — which would then need independent replay and extension). A per-$n$ Lean proof for each $n$ up to a possibly large $n_0$ is not a realistic formalization target. Cost: the $n_0$ extraction dominates.

## Mathlib ingredients — what exists, what's missing

Exists (used by the upstream file itself): 1-dim Hausdorff measure `μH[1]` (`MeasureTheory.HausdorffMeasure`); isometry-invariance of Hausdorff measure (`IsometryEquiv.hausdorffMeasure_preimage` — used in the `one` proof); complex polynomials, `Monic`, `natDegree`.

Missing (precisely):
- No lemniscate API at all (the fc file defines `lemniscate` / `lemniscateLength` itself).
- No arc-length / Hausdorff-measure-of-level-set machinery for polynomial level sets (needed to even state continuity of length in coefficients for (b)).
- No logarithmic capacity, no Cartan's lemma, no convex-hull perimeter bound (needed for (b)'s Eremenko–Hayman core).
- No beta-function closed form for $\ell(z^n - 1) = 2^{1/n} B(1/2, 1/(2n))$ as a Lean identity (needed to compute the RHS of the comparison for any $n$).

## Verdict

**TRACTABLE for (a); NOT YET for (b) and (c).** The first shippable piece is the n = 1 variant: verify the in-file proof builds, then PR it upstream. Hardest step overall: extracting an explicit $n_0$ from Tao's proof — without a number, the middle range has no boundary, and no finite check can start.

## Layout

- `upstream-114.lean` — verbatim upstream file (Apache-2.0) for reference.
- `Challenge.lean` / `Solution.lean` — skeleton (sorry-marked TODOs; nothing proved here yet).
- `Erdos114.lean`, `lakefile.toml`, `lean-toolchain` (v4.35.0-rc2).
- `research/FiniteMiddleRange.md` — gap plan; `research/N1Verification.md` — the n = 1 build-check plan.
