module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage104 : batchTest batch10 104 batch10Tabs[104] = true := by decide +kernel
theorem batch10Stage105 : batchTest batch10 105 batch10Tabs[105] = true := by decide +kernel
theorem batch10Stage106 : batchTest batch10 106 batch10Tabs[106] = true := by decide +kernel
theorem batch10Stage107 : batchTest batch10 107 batch10Tabs[107] = true := by decide +kernel
theorem batch10Stage108 : batchTest batch10 108 batch10Tabs[108] = true := by decide +kernel
theorem batch10Stage109 : batchTest batch10 109 batch10Tabs[109] = true := by decide +kernel
theorem batch10Stage110 : batchTest batch10 110 batch10Tabs[110] = true := by decide +kernel
theorem batch10Stage111 : batchTest batch10 111 batch10Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
