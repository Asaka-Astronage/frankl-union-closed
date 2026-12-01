module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage96 : batchTest batch24 96 batch24Tabs[96] = true := by decide +kernel
theorem batch24Stage97 : batchTest batch24 97 batch24Tabs[97] = true := by decide +kernel
theorem batch24Stage98 : batchTest batch24 98 batch24Tabs[98] = true := by decide +kernel
theorem batch24Stage99 : batchTest batch24 99 batch24Tabs[99] = true := by decide +kernel
theorem batch24Stage100 : batchTest batch24 100 batch24Tabs[100] = true := by decide +kernel
theorem batch24Stage101 : batchTest batch24 101 batch24Tabs[101] = true := by decide +kernel
theorem batch24Stage102 : batchTest batch24 102 batch24Tabs[102] = true := by decide +kernel
theorem batch24Stage103 : batchTest batch24 103 batch24Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
