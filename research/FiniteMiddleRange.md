# Finite middle range [3, n₀] — gap plan

## The gap, exactly

- n = 1: textbook (unit circle, translated).
- n = 2: Eremenko–Hayman 1999 (Bernoulli lemniscate extremal).
- n ≥ n₀: Tao 2025, Theorem 1.1(iv) — full conjecture, unique maximizer up to rotation/translation.
- **Open: 3 ≤ n < n₀**, where n₀ is Tao's threshold: **existential, effectively computable, not stated numerically** (Remark 1.3 of arXiv:2512.12455: "all implied constants are effectively computable, so … the conjecture in full reduces to an explicitly bounded number of degrees, a bound the paper does not state").

## Step 1 (blocks everything): extract an explicit n₀

Work: compute constants through Tao's 56-page proof — the dispersion/origin-repulsion stability analysis, the $2n + O(1)$ and $2n + 4\log 2 + o(1)$ stages, and the final perturbation that turns the asymptotic bound into the sharp one. Output: a number N with a written proof that Theorem 1.1(iv) holds for all n ≥ N. No number, no finite check. This is the hardest step of the whole lane.

Sanity anchor: $\ell(z^n - 1) = 2^{1/n} B(1/2, 1/(2n)) = 2n + 4\log 2 + O(1/n)$ (Tao (1.1)–(1.2), Lemma 3.2). Any extracted N must be consistent with the crossover where Tao's (iii) bound $2n + 4\log 2 + o(1)$ dips below the extremal length — the $o(1)$ term is what has to be made explicit.

## Step 2: close each n in [3, N]

Two routes, not one:

- **(A) Uniform argument.** None known. Tao's method is asymptotic; Eremenko–Hayman is n = 2-specific. A uniform proof for all small n would be a new theorem, not a computation.
- **(B) Per-n certificates.** Reproducible interval-arithmetic certificates (the model: MendozaLab's claimed n ≤ 14 certificate, Rust + `inari` IEEE-1788, Zenodo 10.5281/zenodo.20087919 — unverified forum claim, and its own thread documents a bug in the n = 13 row that required a re-run; independent replay mandatory before relying on it). Cost scales with N: if N is small (tens), this is feasible; if N is astronomical, route (B) is dead and the gap stays open until someone finds (A) or a better N.

Also on record: a cubic-case manuscript (n = 3, sharp estimate via Eremenko–Hayman extremal reduction + Chebyshev/Joukowski, Zenodo 10.5281/zenodo.20318611) — a written n = 3 proof, not a Lean one. If it checks out, n = 3 falls by reading, not computing.

## What this is NOT

- Not a Lean formalization target in the near term: per-n Lean proofs up to an unknown, possibly large N are not realistic, and Tao's 56-page analysis is not formalizable at current capacity.
- Not a density/statistics problem: the gap is finite and exact; the work is a number (N) plus certificates.

## First lemma (after n = 1 ships)

For route (B): a *certified* per-n upper bound method — i.e., a rigorous interval procedure that, given n and a normalized polynomial family, returns a verified upper bound on lemniscate length. The MendozaLab certificate is the prototype to replay first: reproduce its n = 3 row independently before trusting any of it.
