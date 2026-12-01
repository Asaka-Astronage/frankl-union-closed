module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage104 : batchTest batch4 104 batch4Tabs[104] = true := by decide +kernel
theorem batch4Stage105 : batchTest batch4 105 batch4Tabs[105] = true := by decide +kernel
theorem batch4Stage106 : batchTest batch4 106 batch4Tabs[106] = true := by decide +kernel
theorem batch4Stage107 : batchTest batch4 107 batch4Tabs[107] = true := by decide +kernel
theorem batch4Stage108 : batchTest batch4 108 batch4Tabs[108] = true := by decide +kernel
theorem batch4Stage109 : batchTest batch4 109 batch4Tabs[109] = true := by decide +kernel
theorem batch4Stage110 : batchTest batch4 110 batch4Tabs[110] = true := by decide +kernel
theorem batch4Stage111 : batchTest batch4 111 batch4Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
