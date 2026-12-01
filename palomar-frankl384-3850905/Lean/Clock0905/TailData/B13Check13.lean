module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage104 : batchTest batch13 104 batch13Tabs[104] = true := by decide +kernel
theorem batch13Stage105 : batchTest batch13 105 batch13Tabs[105] = true := by decide +kernel
theorem batch13Stage106 : batchTest batch13 106 batch13Tabs[106] = true := by decide +kernel
theorem batch13Stage107 : batchTest batch13 107 batch13Tabs[107] = true := by decide +kernel
theorem batch13Stage108 : batchTest batch13 108 batch13Tabs[108] = true := by decide +kernel
theorem batch13Stage109 : batchTest batch13 109 batch13Tabs[109] = true := by decide +kernel
theorem batch13Stage110 : batchTest batch13 110 batch13Tabs[110] = true := by decide +kernel
theorem batch13Stage111 : batchTest batch13 111 batch13Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
