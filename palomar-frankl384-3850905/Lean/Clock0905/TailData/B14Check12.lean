module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage96 : batchTest batch14 96 batch14Tabs[96] = true := by decide +kernel
theorem batch14Stage97 : batchTest batch14 97 batch14Tabs[97] = true := by decide +kernel
theorem batch14Stage98 : batchTest batch14 98 batch14Tabs[98] = true := by decide +kernel
theorem batch14Stage99 : batchTest batch14 99 batch14Tabs[99] = true := by decide +kernel
theorem batch14Stage100 : batchTest batch14 100 batch14Tabs[100] = true := by decide +kernel
theorem batch14Stage101 : batchTest batch14 101 batch14Tabs[101] = true := by decide +kernel
theorem batch14Stage102 : batchTest batch14 102 batch14Tabs[102] = true := by decide +kernel
theorem batch14Stage103 : batchTest batch14 103 batch14Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
