module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage104 : batchTest batch26 104 batch26Tabs[104] = true := by decide +kernel
theorem batch26Stage105 : batchTest batch26 105 batch26Tabs[105] = true := by decide +kernel
theorem batch26Stage106 : batchTest batch26 106 batch26Tabs[106] = true := by decide +kernel
theorem batch26Stage107 : batchTest batch26 107 batch26Tabs[107] = true := by decide +kernel
theorem batch26Stage108 : batchTest batch26 108 batch26Tabs[108] = true := by decide +kernel
theorem batch26Stage109 : batchTest batch26 109 batch26Tabs[109] = true := by decide +kernel
theorem batch26Stage110 : batchTest batch26 110 batch26Tabs[110] = true := by decide +kernel
theorem batch26Stage111 : batchTest batch26 111 batch26Tabs[111] = true := by decide +kernel

end Frankl.Clock0905.Data
