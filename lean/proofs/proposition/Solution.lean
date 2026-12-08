-- trureturing-ref: ee7fa2a38c08e960e55785b88191af7a521273ca
import Target
import D5.S3.LinearAlgebra.Matrix.LaviConvexEntrywise

theorem wishpool_solution : wishpool_target_prop := by
  intro n r p hr hrn hp
  have hp0 : 0 < p := zero_lt_two.trans hp
  constructor
  · exact LaviResult.power_sum_le hrn hp.le
  · exact LaviResult.exists_power_sum_eq hr hrn (Or.inl (ne_of_gt hp0))
