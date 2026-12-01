module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage104 : batchTest batch30 104 batch30Tabs[104] = true := by decide +kernel
theorem batch30Stage105 : batchTest batch30 105 batch30Tabs[105] = true := by decide +kernel
theorem batch30Stage106 : batchTest batch30 106 batch30Tabs[106] = true := by decide +kernel
theorem batch30Stage107 : batchTest batch30 107 batch30Tabs[107] = true := by decide +kernel
theorem batch30Stage108 : batchTest batch30 108 batch30Tabs[108] = true := by decide +kernel
theorem batch30Stage109 : batchTest batch30 109 batch30Tabs[109] = true := by decide +kernel
theorem batch30Stage110 : batchTest batch30 110 batch30Tabs[110] = true := by decide +kernel
theorem batch30Stage111 : batchTest batch30 111 batch30Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
