module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage96 : batchTest batch1 96 batch1Tabs[96] = true := by decide +kernel
theorem batch1Stage97 : batchTest batch1 97 batch1Tabs[97] = true := by decide +kernel
theorem batch1Stage98 : batchTest batch1 98 batch1Tabs[98] = true := by decide +kernel
theorem batch1Stage99 : batchTest batch1 99 batch1Tabs[99] = true := by decide +kernel
theorem batch1Stage100 : batchTest batch1 100 batch1Tabs[100] = true := by decide +kernel
theorem batch1Stage101 : batchTest batch1 101 batch1Tabs[101] = true := by decide +kernel
theorem batch1Stage102 : batchTest batch1 102 batch1Tabs[102] = true := by decide +kernel
theorem batch1Stage103 : batchTest batch1 103 batch1Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
