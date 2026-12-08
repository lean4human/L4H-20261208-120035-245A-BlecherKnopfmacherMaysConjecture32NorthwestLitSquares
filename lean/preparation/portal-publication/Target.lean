import Mathlib.Combinatorics.Enumerative.Composition
import Mathlib.Topology.Instances.Real.Lemmas

open Filter
open scoped BigOperators Topology

/-- A zero-based column has the height of the corresponding positive part. -/
def blecherColumnHeight {n : ℕ} (c : Composition n) (j : ℕ) : ℕ :=
  c.blocks[j]?.getD 0

/-- A ray toward the northwest is clear if it misses every occupied square's interior. -/
def blecherNwVisible {n : ℕ} (c : Composition n) (x y : ℝ) : Prop :=
  ¬ ∃ (i b : ℕ) (t : ℝ), i < c.length ∧ b < blecherColumnHeight c i ∧ 0 < t ∧
    (i : ℝ) < x - t ∧ x - t < (i : ℝ) + 1 ∧
    (b : ℝ) < y + t ∧ y + t < (b : ℝ) + 1

/-- A visible boundary point in coordinates relative to the cell's lower left corner. -/
def blecherVisibleBoundaryPoint {n : ℕ} (c : Composition n) (j b : ℕ)
    (p : ℝ × ℝ) : Prop :=
  0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1 ∧
    (p.1 = 0 ∨ p.1 = 1 ∨ p.2 = 0 ∨ p.2 = 1) ∧
    blecherNwVisible c ((j : ℝ) + p.1) ((b : ℝ) + p.2)

/-- An occupied cell is lit if two distinct real points of its boundary are visible. -/
def blecherLitCell {n : ℕ} (c : Composition n) (j b : ℕ) : Prop :=
  j < c.length ∧ b < blecherColumnHeight c j ∧
    ∃ p q : ℝ × ℝ, p ≠ q ∧
      blecherVisibleBoundaryPoint c j b p ∧ blecherVisibleBoundaryPoint c j b q

/-- Count lit composition–cell pairs, with each ordered composition counted once. -/
noncomputable def blecherLitCellTotal (n : ℕ) : ℕ := by
  classical
  exact ∑ c : Composition n, ∑ j ∈ Finset.range c.length,
    ((Finset.range (blecherColumnHeight c j)).filter (blecherLitCell c j)).card

/-- Count all composition–cell pairs at the given weight. -/
noncomputable def blecherCellTotal (n : ℕ) : ℕ :=
  ∑ c : Composition n, ∑ j ∈ Finset.range c.length,
    (Finset.range (blecherColumnHeight c j)).card

/-- Conjecture 32, indexed by positive weights through `n = m + 1`. -/
def wishpool_target_prop : Prop :=
  Tendsto (fun m : ℕ => (blecherLitCellTotal (m + 1) : ℝ) / (blecherCellTotal (m + 1) : ℝ))
    atTop (𝓝 (3 / 8 : ℝ))
