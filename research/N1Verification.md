# n = 1 verification plan (first shippable piece)

## The proof in the upstream file

`erdos_114.variants.one` (upstream `114.lean`, lines ~80–91) has no `sorry`:

1. Monic linear `p` equals `X + C (p.coeff 0)` (from `hp.as_sum`, `natDegree = 1`).
2. `lemniscate p` is the preimage of `lemniscate (X^1 - 1)` under translation by `1 + p.coeff 0` (`IsometryEquiv.addRight`), by extensionality + `ring_nf`.
3. `IsometryEquiv.hausdorffMeasure_preimage` turns the length of the preimage into the length of `lemniscate (X^1 - 1)`, closing the `≤` goal by reflexivity.

## What needs checking (in order)

1. **Elaboration**: build the file in the fc environment (`lake env lean` on `114.lean` with the fc toolchain v4.33.1). Confirm zero errors/warnings. Risk points: `hp.as_sum` + `Finset.sum_range_one` simp step; `IsometryEquiv.addRight` argument order; whether `rw` closes the final `≤` goal (needs `le_refl` via `rfl`).
2. **No-sorry audit**: `grep -n sorry` on the file — the `one` variant must have none (the other three variants do, by design).
3. **Upstream PR**: replace nothing else; the PR is just the `one` variant already being proved — actually the proof is already *in* the file, so the shippable act is (a) confirming it builds in CI, and (b) if the file's CI currently fails on it, fixing the elaboration. Check fc CI status for `114.lean` first: if green, the variant is already effectively done and the win is recording it; if red, the fix is the contribution.

## Why this is cheap and real

It is a textbook variant (`@[category textbook]`), the argument is two lines of real mathematics (translate the circle), and every ingredient (`μH[1]`, isometry-invariance of Hausdorff measure) is already in Mathlib. This is the reproducibility-model win at small scale: a claimed proof that someone else can replay with `lake build`.
