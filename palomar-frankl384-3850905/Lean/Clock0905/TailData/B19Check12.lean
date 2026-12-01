module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage96 : batchTest batch19 96 batch19Tabs[96] = true := by decide +kernel
theorem batch19Stage97 : batchTest batch19 97 batch19Tabs[97] = true := by decide +kernel
theorem batch19Stage98 : batchTest batch19 98 batch19Tabs[98] = true := by decide +kernel
theorem batch19Stage99 : batchTest batch19 99 batch19Tabs[99] = true := by decide +kernel
theorem batch19Stage100 : batchTest batch19 100 batch19Tabs[100] = true := by decide +kernel
theorem batch19Stage101 : batchTest batch19 101 batch19Tabs[101] = true := by decide +kernel
theorem batch19Stage102 : batchTest batch19 102 batch19Tabs[102] = true := by decide +kernel
theorem batch19Stage103 : batchTest batch19 103 batch19Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
