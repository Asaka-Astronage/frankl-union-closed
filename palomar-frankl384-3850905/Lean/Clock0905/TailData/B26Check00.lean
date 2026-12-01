module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage0 : batchTest batch26 0 batch26Tabs[0] = true := by decide +kernel
theorem batch26Stage1 : batchTest batch26 1 batch26Tabs[1] = true := by decide +kernel
theorem batch26Stage2 : batchTest batch26 2 batch26Tabs[2] = true := by decide +kernel
theorem batch26Stage3 : batchTest batch26 3 batch26Tabs[3] = true := by decide +kernel
theorem batch26Stage4 : batchTest batch26 4 batch26Tabs[4] = true := by decide +kernel
theorem batch26Stage5 : batchTest batch26 5 batch26Tabs[5] = true := by decide +kernel
theorem batch26Stage6 : batchTest batch26 6 batch26Tabs[6] = true := by decide +kernel
theorem batch26Stage7 : batchTest batch26 7 batch26Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
