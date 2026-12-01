module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage104 : batchTest batch29 104 batch29Tabs[104] = true := by decide +kernel
theorem batch29Stage105 : batchTest batch29 105 batch29Tabs[105] = true := by decide +kernel
theorem batch29Stage106 : batchTest batch29 106 batch29Tabs[106] = true := by decide +kernel
theorem batch29Stage107 : batchTest batch29 107 batch29Tabs[107] = true := by decide +kernel
theorem batch29Stage108 : batchTest batch29 108 batch29Tabs[108] = true := by decide +kernel
theorem batch29Stage109 : batchTest batch29 109 batch29Tabs[109] = true := by decide +kernel
theorem batch29Stage110 : batchTest batch29 110 batch29Tabs[110] = true := by decide +kernel
theorem batch29Stage111 : batchTest batch29 111 batch29Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
