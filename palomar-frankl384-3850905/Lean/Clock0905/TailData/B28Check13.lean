module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage104 : batchTest batch28 104 batch28Tabs[104] = true := by decide +kernel
theorem batch28Stage105 : batchTest batch28 105 batch28Tabs[105] = true := by decide +kernel
theorem batch28Stage106 : batchTest batch28 106 batch28Tabs[106] = true := by decide +kernel
theorem batch28Stage107 : batchTest batch28 107 batch28Tabs[107] = true := by decide +kernel
theorem batch28Stage108 : batchTest batch28 108 batch28Tabs[108] = true := by decide +kernel
theorem batch28Stage109 : batchTest batch28 109 batch28Tabs[109] = true := by decide +kernel
theorem batch28Stage110 : batchTest batch28 110 batch28Tabs[110] = true := by decide +kernel
theorem batch28Stage111 : batchTest batch28 111 batch28Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
