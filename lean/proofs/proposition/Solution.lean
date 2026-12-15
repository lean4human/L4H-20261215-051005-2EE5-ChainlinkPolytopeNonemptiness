-- trureturing-ref: fc12bd3c63b537287dc2340fd9ef7c8da25dc98f
import Target
import D5.S3.Geometry.Convex.ChainlinkCriterion

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro s hs a ℓ ha hℓ
  exact @D5.S3.Geometry.Convex.ChainlinkCriterion.nonempty_iff s hs
    (fun i => (a i : ℝ)) ℓ
