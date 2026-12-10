-- Erdős 114 — scope scaffold (NOT a submission). Mirrors the upstream
-- formal-conjectures statement so the gap plan has exact targets to aim at.
-- All theorems are sorry-marked TODOs. Nothing here is proved.
module

public import Mathlib

@[expose] public section

open Polynomial MeasureTheory Filter

namespace Erdos114Scope

/-- The lemniscate {z : ‖p.eval z‖ = 1} of a complex polynomial p. -/
def lemniscate (p : ℂ[X]) : Set ℂ := {z | ‖p.eval z‖ = 1}

/-- The length of the lemniscate of p, as its one-dimensional Hausdorff measure. -/
noncomputable def lemniscateLength (p : ℂ[X]) : ENNReal := μH[1] (lemniscate p)

/-- Erdős 114 (open): monic p of degree n ≥ 1 has lemniscate length at most
    that of z^n - 1. -/
theorem erdos_114 :
    ∀ n : ℕ, 1 ≤ n → ∀ p : ℂ[X], p.Monic → p.natDegree = n →
      lemniscateLength p ≤ lemniscateLength (X ^ n - 1) := by
  sorry

/-- n = 1 (textbook): upstream file carries a proof; FIRST shippable piece is
    to verify that proof elaborates and PR it upstream. -/
theorem erdos_114_one (p : ℂ[X]) (hp : p.Monic) (hdeg : p.natDegree = 1) :
    lemniscateLength p ≤ lemniscateLength (X ^ 1 - 1) := by
  sorry

/-- n = 2 (Eremenko–Hayman 1999): extremal is the Bernoulli lemniscate. -/
theorem erdos_114_two (p : ℂ[X]) (hp : p.Monic) (hdeg : p.natDegree = 2) :
    lemniscateLength p ≤ lemniscateLength (X ^ 2 - 1) := by
  sorry

/-- The finite middle range: once Tao's n₀ is made explicit, every n in
    [3, n₀] must be closed individually (or by a uniform argument, none known).
    This is a statement schema, not yet a theorem with a known proof. -/
theorem erdos_114_middle (n₀ : ℕ) (hn₀ : 3 ≤ n₀)
    (hTao : ∀ n ≥ n₀, ∀ p : ℂ[X], p.Monic → p.natDegree = n →
      lemniscateLength p ≤ lemniscateLength (X ^ n - 1))
    (hmid : ∀ n, 3 ≤ n → n < n₀ → ∀ p : ℂ[X], p.Monic → p.natDegree = n →
      lemniscateLength p ≤ lemniscateLength (X ^ n - 1)) :
    ∀ n : ℕ, 1 ≤ n → ∀ p : ℂ[X], p.Monic → p.natDegree = n →
      lemniscateLength p ≤ lemniscateLength (X ^ n - 1) := by
  sorry

end Erdos114Scope
