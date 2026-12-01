module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage104 : batchTest batch5 104 batch5Tabs[104] = true := by decide +kernel
theorem batch5Stage105 : batchTest batch5 105 batch5Tabs[105] = true := by decide +kernel
theorem batch5Stage106 : batchTest batch5 106 batch5Tabs[106] = true := by decide +kernel
theorem batch5Stage107 : batchTest batch5 107 batch5Tabs[107] = true := by decide +kernel
theorem batch5Stage108 : batchTest batch5 108 batch5Tabs[108] = true := by decide +kernel
theorem batch5Stage109 : batchTest batch5 109 batch5Tabs[109] = true := by decide +kernel
theorem batch5Stage110 : batchTest batch5 110 batch5Tabs[110] = true := by decide +kernel
theorem batch5Stage111 : batchTest batch5 111 batch5Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
