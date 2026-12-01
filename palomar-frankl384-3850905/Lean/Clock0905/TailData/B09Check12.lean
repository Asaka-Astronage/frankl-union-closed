module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage96 : batchTest batch9 96 batch9Tabs[96] = true := by decide +kernel
theorem batch9Stage97 : batchTest batch9 97 batch9Tabs[97] = true := by decide +kernel
theorem batch9Stage98 : batchTest batch9 98 batch9Tabs[98] = true := by decide +kernel
theorem batch9Stage99 : batchTest batch9 99 batch9Tabs[99] = true := by decide +kernel
theorem batch9Stage100 : batchTest batch9 100 batch9Tabs[100] = true := by decide +kernel
theorem batch9Stage101 : batchTest batch9 101 batch9Tabs[101] = true := by decide +kernel
theorem batch9Stage102 : batchTest batch9 102 batch9Tabs[102] = true := by decide +kernel
theorem batch9Stage103 : batchTest batch9 103 batch9Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
