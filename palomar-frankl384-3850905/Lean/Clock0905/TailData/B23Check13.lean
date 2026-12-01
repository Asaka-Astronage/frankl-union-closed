module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage104 : batchTest batch23 104 batch23Tabs[104] = true := by decide +kernel
theorem batch23Stage105 : batchTest batch23 105 batch23Tabs[105] = true := by decide +kernel
theorem batch23Stage106 : batchTest batch23 106 batch23Tabs[106] = true := by decide +kernel
theorem batch23Stage107 : batchTest batch23 107 batch23Tabs[107] = true := by decide +kernel
theorem batch23Stage108 : batchTest batch23 108 batch23Tabs[108] = true := by decide +kernel
theorem batch23Stage109 : batchTest batch23 109 batch23Tabs[109] = true := by decide +kernel
theorem batch23Stage110 : batchTest batch23 110 batch23Tabs[110] = true := by decide +kernel
theorem batch23Stage111 : batchTest batch23 111 batch23Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
