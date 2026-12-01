module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage104 : batchTest batch27 104 batch27Tabs[104] = true := by decide +kernel
theorem batch27Stage105 : batchTest batch27 105 batch27Tabs[105] = true := by decide +kernel
theorem batch27Stage106 : batchTest batch27 106 batch27Tabs[106] = true := by decide +kernel
theorem batch27Stage107 : batchTest batch27 107 batch27Tabs[107] = true := by decide +kernel
theorem batch27Stage108 : batchTest batch27 108 batch27Tabs[108] = true := by decide +kernel
theorem batch27Stage109 : batchTest batch27 109 batch27Tabs[109] = true := by decide +kernel
theorem batch27Stage110 : batchTest batch27 110 batch27Tabs[110] = true := by decide +kernel
theorem batch27Stage111 : batchTest batch27 111 batch27Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
