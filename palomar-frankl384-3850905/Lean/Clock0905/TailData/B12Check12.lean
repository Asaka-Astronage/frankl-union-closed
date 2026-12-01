module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage96 : batchTest batch12 96 batch12Tabs[96] = true := by decide +kernel
theorem batch12Stage97 : batchTest batch12 97 batch12Tabs[97] = true := by decide +kernel
theorem batch12Stage98 : batchTest batch12 98 batch12Tabs[98] = true := by decide +kernel
theorem batch12Stage99 : batchTest batch12 99 batch12Tabs[99] = true := by decide +kernel
theorem batch12Stage100 : batchTest batch12 100 batch12Tabs[100] = true := by decide +kernel
theorem batch12Stage101 : batchTest batch12 101 batch12Tabs[101] = true := by decide +kernel
theorem batch12Stage102 : batchTest batch12 102 batch12Tabs[102] = true := by decide +kernel
theorem batch12Stage103 : batchTest batch12 103 batch12Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
