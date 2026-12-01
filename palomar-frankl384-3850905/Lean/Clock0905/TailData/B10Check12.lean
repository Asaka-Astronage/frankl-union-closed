module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage96 : batchTest batch10 96 batch10Tabs[96] = true := by decide +kernel
theorem batch10Stage97 : batchTest batch10 97 batch10Tabs[97] = true := by decide +kernel
theorem batch10Stage98 : batchTest batch10 98 batch10Tabs[98] = true := by decide +kernel
theorem batch10Stage99 : batchTest batch10 99 batch10Tabs[99] = true := by decide +kernel
theorem batch10Stage100 : batchTest batch10 100 batch10Tabs[100] = true := by decide +kernel
theorem batch10Stage101 : batchTest batch10 101 batch10Tabs[101] = true := by decide +kernel
theorem batch10Stage102 : batchTest batch10 102 batch10Tabs[102] = true := by decide +kernel
theorem batch10Stage103 : batchTest batch10 103 batch10Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
