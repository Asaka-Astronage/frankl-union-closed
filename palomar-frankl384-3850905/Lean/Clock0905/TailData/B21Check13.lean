module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage104 : batchTest batch21 104 batch21Tabs[104] = true := by decide +kernel
theorem batch21Stage105 : batchTest batch21 105 batch21Tabs[105] = true := by decide +kernel
theorem batch21Stage106 : batchTest batch21 106 batch21Tabs[106] = true := by decide +kernel
theorem batch21Stage107 : batchTest batch21 107 batch21Tabs[107] = true := by decide +kernel
theorem batch21Stage108 : batchTest batch21 108 batch21Tabs[108] = true := by decide +kernel
theorem batch21Stage109 : batchTest batch21 109 batch21Tabs[109] = true := by decide +kernel
theorem batch21Stage110 : batchTest batch21 110 batch21Tabs[110] = true := by decide +kernel
theorem batch21Stage111 : batchTest batch21 111 batch21Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
