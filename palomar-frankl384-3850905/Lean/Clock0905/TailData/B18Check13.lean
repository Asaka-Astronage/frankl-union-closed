module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage104 : batchTest batch18 104 batch18Tabs[104] = true := by decide +kernel
theorem batch18Stage105 : batchTest batch18 105 batch18Tabs[105] = true := by decide +kernel
theorem batch18Stage106 : batchTest batch18 106 batch18Tabs[106] = true := by decide +kernel
theorem batch18Stage107 : batchTest batch18 107 batch18Tabs[107] = true := by decide +kernel
theorem batch18Stage108 : batchTest batch18 108 batch18Tabs[108] = true := by decide +kernel
theorem batch18Stage109 : batchTest batch18 109 batch18Tabs[109] = true := by decide +kernel
theorem batch18Stage110 : batchTest batch18 110 batch18Tabs[110] = true := by decide +kernel
theorem batch18Stage111 : batchTest batch18 111 batch18Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
