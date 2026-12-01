module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage104 : batchTest batch24 104 batch24Tabs[104] = true := by decide +kernel
theorem batch24Stage105 : batchTest batch24 105 batch24Tabs[105] = true := by decide +kernel
theorem batch24Stage106 : batchTest batch24 106 batch24Tabs[106] = true := by decide +kernel
theorem batch24Stage107 : batchTest batch24 107 batch24Tabs[107] = true := by decide +kernel
theorem batch24Stage108 : batchTest batch24 108 batch24Tabs[108] = true := by decide +kernel
theorem batch24Stage109 : batchTest batch24 109 batch24Tabs[109] = true := by decide +kernel
theorem batch24Stage110 : batchTest batch24 110 batch24Tabs[110] = true := by decide +kernel
theorem batch24Stage111 : batchTest batch24 111 batch24Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
