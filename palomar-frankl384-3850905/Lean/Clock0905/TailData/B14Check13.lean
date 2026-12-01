module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage104 : batchTest batch14 104 batch14Tabs[104] = true := by decide +kernel
theorem batch14Stage105 : batchTest batch14 105 batch14Tabs[105] = true := by decide +kernel
theorem batch14Stage106 : batchTest batch14 106 batch14Tabs[106] = true := by decide +kernel
theorem batch14Stage107 : batchTest batch14 107 batch14Tabs[107] = true := by decide +kernel
theorem batch14Stage108 : batchTest batch14 108 batch14Tabs[108] = true := by decide +kernel
theorem batch14Stage109 : batchTest batch14 109 batch14Tabs[109] = true := by decide +kernel
theorem batch14Stage110 : batchTest batch14 110 batch14Tabs[110] = true := by decide +kernel
theorem batch14Stage111 : batchTest batch14 111 batch14Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
