module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage104 : batchTest batch25 104 batch25Tabs[104] = true := by decide +kernel
theorem batch25Stage105 : batchTest batch25 105 batch25Tabs[105] = true := by decide +kernel
theorem batch25Stage106 : batchTest batch25 106 batch25Tabs[106] = true := by decide +kernel
theorem batch25Stage107 : batchTest batch25 107 batch25Tabs[107] = true := by decide +kernel
theorem batch25Stage108 : batchTest batch25 108 batch25Tabs[108] = true := by decide +kernel
theorem batch25Stage109 : batchTest batch25 109 batch25Tabs[109] = true := by decide +kernel
theorem batch25Stage110 : batchTest batch25 110 batch25Tabs[110] = true := by decide +kernel
theorem batch25Stage111 : batchTest batch25 111 batch25Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
