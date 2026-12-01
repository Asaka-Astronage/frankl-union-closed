module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage0 : batchTest batch13 0 batch13Tabs[0] = true := by decide +kernel
theorem batch13Stage1 : batchTest batch13 1 batch13Tabs[1] = true := by decide +kernel
theorem batch13Stage2 : batchTest batch13 2 batch13Tabs[2] = true := by decide +kernel
theorem batch13Stage3 : batchTest batch13 3 batch13Tabs[3] = true := by decide +kernel
theorem batch13Stage4 : batchTest batch13 4 batch13Tabs[4] = true := by decide +kernel
theorem batch13Stage5 : batchTest batch13 5 batch13Tabs[5] = true := by decide +kernel
theorem batch13Stage6 : batchTest batch13 6 batch13Tabs[6] = true := by decide +kernel
theorem batch13Stage7 : batchTest batch13 7 batch13Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
