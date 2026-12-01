module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage104 : batchTest batch1 104 batch1Tabs[104] = true := by decide +kernel
theorem batch1Stage105 : batchTest batch1 105 batch1Tabs[105] = true := by decide +kernel
theorem batch1Stage106 : batchTest batch1 106 batch1Tabs[106] = true := by decide +kernel
theorem batch1Stage107 : batchTest batch1 107 batch1Tabs[107] = true := by decide +kernel
theorem batch1Stage108 : batchTest batch1 108 batch1Tabs[108] = true := by decide +kernel
theorem batch1Stage109 : batchTest batch1 109 batch1Tabs[109] = true := by decide +kernel
theorem batch1Stage110 : batchTest batch1 110 batch1Tabs[110] = true := by decide +kernel
theorem batch1Stage111 : batchTest batch1 111 batch1Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
