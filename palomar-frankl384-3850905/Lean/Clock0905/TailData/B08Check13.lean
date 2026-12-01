module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage104 : batchTest batch8 104 batch8Tabs[104] = true := by decide +kernel
theorem batch8Stage105 : batchTest batch8 105 batch8Tabs[105] = true := by decide +kernel
theorem batch8Stage106 : batchTest batch8 106 batch8Tabs[106] = true := by decide +kernel
theorem batch8Stage107 : batchTest batch8 107 batch8Tabs[107] = true := by decide +kernel
theorem batch8Stage108 : batchTest batch8 108 batch8Tabs[108] = true := by decide +kernel
theorem batch8Stage109 : batchTest batch8 109 batch8Tabs[109] = true := by decide +kernel
theorem batch8Stage110 : batchTest batch8 110 batch8Tabs[110] = true := by decide +kernel
theorem batch8Stage111 : batchTest batch8 111 batch8Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
