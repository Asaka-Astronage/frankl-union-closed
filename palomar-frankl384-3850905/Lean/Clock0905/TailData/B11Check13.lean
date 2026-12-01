module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage104 : batchTest batch11 104 batch11Tabs[104] = true := by decide +kernel
theorem batch11Stage105 : batchTest batch11 105 batch11Tabs[105] = true := by decide +kernel
theorem batch11Stage106 : batchTest batch11 106 batch11Tabs[106] = true := by decide +kernel
theorem batch11Stage107 : batchTest batch11 107 batch11Tabs[107] = true := by decide +kernel
theorem batch11Stage108 : batchTest batch11 108 batch11Tabs[108] = true := by decide +kernel
theorem batch11Stage109 : batchTest batch11 109 batch11Tabs[109] = true := by decide +kernel
theorem batch11Stage110 : batchTest batch11 110 batch11Tabs[110] = true := by decide +kernel
theorem batch11Stage111 : batchTest batch11 111 batch11Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
