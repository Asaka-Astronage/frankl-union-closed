module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage104 : batchTest batch9 104 batch9Tabs[104] = true := by decide +kernel
theorem batch9Stage105 : batchTest batch9 105 batch9Tabs[105] = true := by decide +kernel
theorem batch9Stage106 : batchTest batch9 106 batch9Tabs[106] = true := by decide +kernel
theorem batch9Stage107 : batchTest batch9 107 batch9Tabs[107] = true := by decide +kernel
theorem batch9Stage108 : batchTest batch9 108 batch9Tabs[108] = true := by decide +kernel
theorem batch9Stage109 : batchTest batch9 109 batch9Tabs[109] = true := by decide +kernel
theorem batch9Stage110 : batchTest batch9 110 batch9Tabs[110] = true := by decide +kernel
theorem batch9Stage111 : batchTest batch9 111 batch9Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
