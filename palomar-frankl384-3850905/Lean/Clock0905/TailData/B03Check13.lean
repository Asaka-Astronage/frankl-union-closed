module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage104 : batchTest batch3 104 batch3Tabs[104] = true := by decide +kernel
theorem batch3Stage105 : batchTest batch3 105 batch3Tabs[105] = true := by decide +kernel
theorem batch3Stage106 : batchTest batch3 106 batch3Tabs[106] = true := by decide +kernel
theorem batch3Stage107 : batchTest batch3 107 batch3Tabs[107] = true := by decide +kernel
theorem batch3Stage108 : batchTest batch3 108 batch3Tabs[108] = true := by decide +kernel
theorem batch3Stage109 : batchTest batch3 109 batch3Tabs[109] = true := by decide +kernel
theorem batch3Stage110 : batchTest batch3 110 batch3Tabs[110] = true := by decide +kernel
theorem batch3Stage111 : batchTest batch3 111 batch3Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
