module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage96 : batchTest batch26 96 batch26Tabs[96] = true := by decide +kernel
theorem batch26Stage97 : batchTest batch26 97 batch26Tabs[97] = true := by decide +kernel
theorem batch26Stage98 : batchTest batch26 98 batch26Tabs[98] = true := by decide +kernel
theorem batch26Stage99 : batchTest batch26 99 batch26Tabs[99] = true := by decide +kernel
theorem batch26Stage100 : batchTest batch26 100 batch26Tabs[100] = true := by decide +kernel
theorem batch26Stage101 : batchTest batch26 101 batch26Tabs[101] = true := by decide +kernel
theorem batch26Stage102 : batchTest batch26 102 batch26Tabs[102] = true := by decide +kernel
theorem batch26Stage103 : batchTest batch26 103 batch26Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
