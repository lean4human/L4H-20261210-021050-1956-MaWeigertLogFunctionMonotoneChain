-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Analytic.LogFunctionMonotoneChain

theorem wishpool_solution : wishpool_target_prop := by
  intro n _hn
  exact D5.S3.Analytic.LogFunctionMonotoneChain.result n
