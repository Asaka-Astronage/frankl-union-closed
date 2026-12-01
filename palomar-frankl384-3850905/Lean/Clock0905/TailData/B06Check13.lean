module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage104 : batchTest batch6 104 batch6Tabs[104] = true := by decide +kernel
theorem batch6Stage105 : batchTest batch6 105 batch6Tabs[105] = true := by decide +kernel
theorem batch6Stage106 : batchTest batch6 106 batch6Tabs[106] = true := by decide +kernel
theorem batch6Stage107 : batchTest batch6 107 batch6Tabs[107] = true := by decide +kernel
theorem batch6Stage108 : batchTest batch6 108 batch6Tabs[108] = true := by decide +kernel
theorem batch6Stage109 : batchTest batch6 109 batch6Tabs[109] = true := by decide +kernel
theorem batch6Stage110 : batchTest batch6 110 batch6Tabs[110] = true := by decide +kernel
theorem batch6Stage111 : batchTest batch6 111 batch6Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
