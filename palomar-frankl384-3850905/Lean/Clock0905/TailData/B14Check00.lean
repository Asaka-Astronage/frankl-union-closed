module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage0 : batchTest batch14 0 batch14Tabs[0] = true := by decide +kernel
theorem batch14Stage1 : batchTest batch14 1 batch14Tabs[1] = true := by decide +kernel
theorem batch14Stage2 : batchTest batch14 2 batch14Tabs[2] = true := by decide +kernel
theorem batch14Stage3 : batchTest batch14 3 batch14Tabs[3] = true := by decide +kernel
theorem batch14Stage4 : batchTest batch14 4 batch14Tabs[4] = true := by decide +kernel
theorem batch14Stage5 : batchTest batch14 5 batch14Tabs[5] = true := by decide +kernel
theorem batch14Stage6 : batchTest batch14 6 batch14Tabs[6] = true := by decide +kernel
theorem batch14Stage7 : batchTest batch14 7 batch14Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
