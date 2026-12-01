module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage104 : batchTest batch16 104 batch16Tabs[104] = true := by decide +kernel
theorem batch16Stage105 : batchTest batch16 105 batch16Tabs[105] = true := by decide +kernel
theorem batch16Stage106 : batchTest batch16 106 batch16Tabs[106] = true := by decide +kernel
theorem batch16Stage107 : batchTest batch16 107 batch16Tabs[107] = true := by decide +kernel
theorem batch16Stage108 : batchTest batch16 108 batch16Tabs[108] = true := by decide +kernel
theorem batch16Stage109 : batchTest batch16 109 batch16Tabs[109] = true := by decide +kernel
theorem batch16Stage110 : batchTest batch16 110 batch16Tabs[110] = true := by decide +kernel
theorem batch16Stage111 : batchTest batch16 111 batch16Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
