module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage96 : batchTest batch29 96 batch29Tabs[96] = true := by decide +kernel
theorem batch29Stage97 : batchTest batch29 97 batch29Tabs[97] = true := by decide +kernel
theorem batch29Stage98 : batchTest batch29 98 batch29Tabs[98] = true := by decide +kernel
theorem batch29Stage99 : batchTest batch29 99 batch29Tabs[99] = true := by decide +kernel
theorem batch29Stage100 : batchTest batch29 100 batch29Tabs[100] = true := by decide +kernel
theorem batch29Stage101 : batchTest batch29 101 batch29Tabs[101] = true := by decide +kernel
theorem batch29Stage102 : batchTest batch29 102 batch29Tabs[102] = true := by decide +kernel
theorem batch29Stage103 : batchTest batch29 103 batch29Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
