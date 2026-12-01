module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage32 : batchTest batch13 32 batch13Tabs[32] = true := by decide +kernel
theorem batch13Stage33 : batchTest batch13 33 batch13Tabs[33] = true := by decide +kernel
theorem batch13Stage34 : batchTest batch13 34 batch13Tabs[34] = true := by decide +kernel
theorem batch13Stage35 : batchTest batch13 35 batch13Tabs[35] = true := by decide +kernel
theorem batch13Stage36 : batchTest batch13 36 batch13Tabs[36] = true := by decide +kernel
theorem batch13Stage37 : batchTest batch13 37 batch13Tabs[37] = true := by decide +kernel
theorem batch13Stage38 : batchTest batch13 38 batch13Tabs[38] = true := by decide +kernel
theorem batch13Stage39 : batchTest batch13 39 batch13Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
