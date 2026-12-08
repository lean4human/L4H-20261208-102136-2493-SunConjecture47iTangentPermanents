-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Combinatorics.Permanental.SunTrigonometricPermanents

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn hOdd hComposite
  exact (D5.S3.Combinatorics.Permanental.SunTrigonometricPermanents.result n hn hOdd hComposite).2
