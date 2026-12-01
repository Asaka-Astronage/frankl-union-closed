module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage104 : batchTest batch20 104 batch20Tabs[104] = true := by decide +kernel
theorem batch20Stage105 : batchTest batch20 105 batch20Tabs[105] = true := by decide +kernel
theorem batch20Stage106 : batchTest batch20 106 batch20Tabs[106] = true := by decide +kernel
theorem batch20Stage107 : batchTest batch20 107 batch20Tabs[107] = true := by decide +kernel
theorem batch20Stage108 : batchTest batch20 108 batch20Tabs[108] = true := by decide +kernel
theorem batch20Stage109 : batchTest batch20 109 batch20Tabs[109] = true := by decide +kernel
theorem batch20Stage110 : batchTest batch20 110 batch20Tabs[110] = true := by decide +kernel
theorem batch20Stage111 : batchTest batch20 111 batch20Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
