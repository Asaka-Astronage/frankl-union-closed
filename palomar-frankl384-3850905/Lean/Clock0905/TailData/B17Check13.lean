module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage104 : batchTest batch17 104 batch17Tabs[104] = true := by decide +kernel
theorem batch17Stage105 : batchTest batch17 105 batch17Tabs[105] = true := by decide +kernel
theorem batch17Stage106 : batchTest batch17 106 batch17Tabs[106] = true := by decide +kernel
theorem batch17Stage107 : batchTest batch17 107 batch17Tabs[107] = true := by decide +kernel
theorem batch17Stage108 : batchTest batch17 108 batch17Tabs[108] = true := by decide +kernel
theorem batch17Stage109 : batchTest batch17 109 batch17Tabs[109] = true := by decide +kernel
theorem batch17Stage110 : batchTest batch17 110 batch17Tabs[110] = true := by decide +kernel
theorem batch17Stage111 : batchTest batch17 111 batch17Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
