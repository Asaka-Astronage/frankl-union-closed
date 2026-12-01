module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage0 : batchTest batch23 0 batch23Tabs[0] = true := by decide +kernel
theorem batch23Stage1 : batchTest batch23 1 batch23Tabs[1] = true := by decide +kernel
theorem batch23Stage2 : batchTest batch23 2 batch23Tabs[2] = true := by decide +kernel
theorem batch23Stage3 : batchTest batch23 3 batch23Tabs[3] = true := by decide +kernel
theorem batch23Stage4 : batchTest batch23 4 batch23Tabs[4] = true := by decide +kernel
theorem batch23Stage5 : batchTest batch23 5 batch23Tabs[5] = true := by decide +kernel
theorem batch23Stage6 : batchTest batch23 6 batch23Tabs[6] = true := by decide +kernel
theorem batch23Stage7 : batchTest batch23 7 batch23Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
