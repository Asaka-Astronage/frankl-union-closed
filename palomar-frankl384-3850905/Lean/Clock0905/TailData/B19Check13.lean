module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage104 : batchTest batch19 104 batch19Tabs[104] = true := by decide +kernel
theorem batch19Stage105 : batchTest batch19 105 batch19Tabs[105] = true := by decide +kernel
theorem batch19Stage106 : batchTest batch19 106 batch19Tabs[106] = true := by decide +kernel
theorem batch19Stage107 : batchTest batch19 107 batch19Tabs[107] = true := by decide +kernel
theorem batch19Stage108 : batchTest batch19 108 batch19Tabs[108] = true := by decide +kernel
theorem batch19Stage109 : batchTest batch19 109 batch19Tabs[109] = true := by decide +kernel
theorem batch19Stage110 : batchTest batch19 110 batch19Tabs[110] = true := by decide +kernel
theorem batch19Stage111 : batchTest batch19 111 batch19Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
