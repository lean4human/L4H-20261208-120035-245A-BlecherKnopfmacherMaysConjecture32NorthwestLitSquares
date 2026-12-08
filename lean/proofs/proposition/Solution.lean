-- trureturing-ref: 6a8f937d37846efcc7c664305f7b5038f5239c57
import Target
import D5.S3.Combinatorics.Compositions.BlecherRealRay

open Filter
open scoped Topology

theorem wishpool_solution : wishpool_target_prop := by
  change Tendsto (fun m : ℕ =>
    (BlecherIllumination.totalRealCells (m + 1) : ℝ) /
      (BlecherIllumination.totalBargraphCells (m + 1) : ℝ)) atTop (𝓝 (3 / 8 : ℝ))
  exact BlecherIllumination.totalRealCells_proportion_tendsto.comp (tendsto_add_atTop_nat 1)
