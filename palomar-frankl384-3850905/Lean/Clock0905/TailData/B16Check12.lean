module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage96 : batchTest batch16 96 batch16Tabs[96] = true := by decide +kernel
theorem batch16Stage97 : batchTest batch16 97 batch16Tabs[97] = true := by decide +kernel
theorem batch16Stage98 : batchTest batch16 98 batch16Tabs[98] = true := by decide +kernel
theorem batch16Stage99 : batchTest batch16 99 batch16Tabs[99] = true := by decide +kernel
theorem batch16Stage100 : batchTest batch16 100 batch16Tabs[100] = true := by decide +kernel
theorem batch16Stage101 : batchTest batch16 101 batch16Tabs[101] = true := by decide +kernel
theorem batch16Stage102 : batchTest batch16 102 batch16Tabs[102] = true := by decide +kernel
theorem batch16Stage103 : batchTest batch16 103 batch16Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
