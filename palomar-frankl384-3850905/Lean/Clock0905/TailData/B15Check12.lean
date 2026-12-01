module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage96 : batchTest batch15 96 batch15Tabs[96] = true := by decide +kernel
theorem batch15Stage97 : batchTest batch15 97 batch15Tabs[97] = true := by decide +kernel
theorem batch15Stage98 : batchTest batch15 98 batch15Tabs[98] = true := by decide +kernel
theorem batch15Stage99 : batchTest batch15 99 batch15Tabs[99] = true := by decide +kernel
theorem batch15Stage100 : batchTest batch15 100 batch15Tabs[100] = true := by decide +kernel
theorem batch15Stage101 : batchTest batch15 101 batch15Tabs[101] = true := by decide +kernel
theorem batch15Stage102 : batchTest batch15 102 batch15Tabs[102] = true := by decide +kernel
theorem batch15Stage103 : batchTest batch15 103 batch15Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
