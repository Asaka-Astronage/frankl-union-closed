module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage104 : batchTest batch22 104 batch22Tabs[104] = true := by decide +kernel
theorem batch22Stage105 : batchTest batch22 105 batch22Tabs[105] = true := by decide +kernel
theorem batch22Stage106 : batchTest batch22 106 batch22Tabs[106] = true := by decide +kernel
theorem batch22Stage107 : batchTest batch22 107 batch22Tabs[107] = true := by decide +kernel
theorem batch22Stage108 : batchTest batch22 108 batch22Tabs[108] = true := by decide +kernel
theorem batch22Stage109 : batchTest batch22 109 batch22Tabs[109] = true := by decide +kernel
theorem batch22Stage110 : batchTest batch22 110 batch22Tabs[110] = true := by decide +kernel
theorem batch22Stage111 : batchTest batch22 111 batch22Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
