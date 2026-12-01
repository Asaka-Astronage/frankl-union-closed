module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage104 : batchTest batch2 104 batch2Tabs[104] = true := by decide +kernel
theorem batch2Stage105 : batchTest batch2 105 batch2Tabs[105] = true := by decide +kernel
theorem batch2Stage106 : batchTest batch2 106 batch2Tabs[106] = true := by decide +kernel
theorem batch2Stage107 : batchTest batch2 107 batch2Tabs[107] = true := by decide +kernel
theorem batch2Stage108 : batchTest batch2 108 batch2Tabs[108] = true := by decide +kernel
theorem batch2Stage109 : batchTest batch2 109 batch2Tabs[109] = true := by decide +kernel
theorem batch2Stage110 : batchTest batch2 110 batch2Tabs[110] = true := by decide +kernel
theorem batch2Stage111 : batchTest batch2 111 batch2Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
