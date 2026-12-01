module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage104 : batchTest batch12 104 batch12Tabs[104] = true := by decide +kernel
theorem batch12Stage105 : batchTest batch12 105 batch12Tabs[105] = true := by decide +kernel
theorem batch12Stage106 : batchTest batch12 106 batch12Tabs[106] = true := by decide +kernel
theorem batch12Stage107 : batchTest batch12 107 batch12Tabs[107] = true := by decide +kernel
theorem batch12Stage108 : batchTest batch12 108 batch12Tabs[108] = true := by decide +kernel
theorem batch12Stage109 : batchTest batch12 109 batch12Tabs[109] = true := by decide +kernel
theorem batch12Stage110 : batchTest batch12 110 batch12Tabs[110] = true := by decide +kernel
theorem batch12Stage111 : batchTest batch12 111 batch12Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
