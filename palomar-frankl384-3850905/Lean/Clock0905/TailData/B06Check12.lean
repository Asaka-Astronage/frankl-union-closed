module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage96 : batchTest batch6 96 batch6Tabs[96] = true := by decide +kernel
theorem batch6Stage97 : batchTest batch6 97 batch6Tabs[97] = true := by decide +kernel
theorem batch6Stage98 : batchTest batch6 98 batch6Tabs[98] = true := by decide +kernel
theorem batch6Stage99 : batchTest batch6 99 batch6Tabs[99] = true := by decide +kernel
theorem batch6Stage100 : batchTest batch6 100 batch6Tabs[100] = true := by decide +kernel
theorem batch6Stage101 : batchTest batch6 101 batch6Tabs[101] = true := by decide +kernel
theorem batch6Stage102 : batchTest batch6 102 batch6Tabs[102] = true := by decide +kernel
theorem batch6Stage103 : batchTest batch6 103 batch6Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
