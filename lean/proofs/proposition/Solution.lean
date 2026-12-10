-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233171DiagonalStrip

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233171_count_eq (n : ℕ) :
    HardinA233171.count n = HardinA233171DiagonalStrip.a n := by
  classical
  unfold HardinA233171.count HardinA233171DiagonalStrip.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  simpa only [hardinA233171_count_eq] using HardinA233171DiagonalStrip.result n
