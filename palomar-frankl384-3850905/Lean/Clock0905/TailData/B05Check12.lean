module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage96 : batchTest batch5 96 batch5Tabs[96] = true := by decide +kernel
theorem batch5Stage97 : batchTest batch5 97 batch5Tabs[97] = true := by decide +kernel
theorem batch5Stage98 : batchTest batch5 98 batch5Tabs[98] = true := by decide +kernel
theorem batch5Stage99 : batchTest batch5 99 batch5Tabs[99] = true := by decide +kernel
theorem batch5Stage100 : batchTest batch5 100 batch5Tabs[100] = true := by decide +kernel
theorem batch5Stage101 : batchTest batch5 101 batch5Tabs[101] = true := by decide +kernel
theorem batch5Stage102 : batchTest batch5 102 batch5Tabs[102] = true := by decide +kernel
theorem batch5Stage103 : batchTest batch5 103 batch5Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
