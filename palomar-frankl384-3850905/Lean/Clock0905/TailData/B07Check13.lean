module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage104 : batchTest batch7 104 batch7Tabs[104] = true := by decide +kernel
theorem batch7Stage105 : batchTest batch7 105 batch7Tabs[105] = true := by decide +kernel
theorem batch7Stage106 : batchTest batch7 106 batch7Tabs[106] = true := by decide +kernel
theorem batch7Stage107 : batchTest batch7 107 batch7Tabs[107] = true := by decide +kernel
theorem batch7Stage108 : batchTest batch7 108 batch7Tabs[108] = true := by decide +kernel
theorem batch7Stage109 : batchTest batch7 109 batch7Tabs[109] = true := by decide +kernel
theorem batch7Stage110 : batchTest batch7 110 batch7Tabs[110] = true := by decide +kernel
theorem batch7Stage111 : batchTest batch7 111 batch7Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
