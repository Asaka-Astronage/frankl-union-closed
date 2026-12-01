module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage104 : batchTest batch15 104 batch15Tabs[104] = true := by decide +kernel
theorem batch15Stage105 : batchTest batch15 105 batch15Tabs[105] = true := by decide +kernel
theorem batch15Stage106 : batchTest batch15 106 batch15Tabs[106] = true := by decide +kernel
theorem batch15Stage107 : batchTest batch15 107 batch15Tabs[107] = true := by decide +kernel
theorem batch15Stage108 : batchTest batch15 108 batch15Tabs[108] = true := by decide +kernel
theorem batch15Stage109 : batchTest batch15 109 batch15Tabs[109] = true := by decide +kernel
theorem batch15Stage110 : batchTest batch15 110 batch15Tabs[110] = true := by decide +kernel
theorem batch15Stage111 : batchTest batch15 111 batch15Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
