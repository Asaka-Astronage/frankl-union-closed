module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage104 : batchTest batch0 104 batch0Tabs[104] = true := by decide +kernel
theorem batch0Stage105 : batchTest batch0 105 batch0Tabs[105] = true := by decide +kernel
theorem batch0Stage106 : batchTest batch0 106 batch0Tabs[106] = true := by decide +kernel
theorem batch0Stage107 : batchTest batch0 107 batch0Tabs[107] = true := by decide +kernel
theorem batch0Stage108 : batchTest batch0 108 batch0Tabs[108] = true := by decide +kernel
theorem batch0Stage109 : batchTest batch0 109 batch0Tabs[109] = true := by decide +kernel
theorem batch0Stage110 : batchTest batch0 110 batch0Tabs[110] = true := by decide +kernel
theorem batch0Stage111 : batchTest batch0 111 batch0Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
