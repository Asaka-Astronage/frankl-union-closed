module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage96 : batchTest batch27 96 batch27Tabs[96] = true := by decide +kernel
theorem batch27Stage97 : batchTest batch27 97 batch27Tabs[97] = true := by decide +kernel
theorem batch27Stage98 : batchTest batch27 98 batch27Tabs[98] = true := by decide +kernel
theorem batch27Stage99 : batchTest batch27 99 batch27Tabs[99] = true := by decide +kernel
theorem batch27Stage100 : batchTest batch27 100 batch27Tabs[100] = true := by decide +kernel
theorem batch27Stage101 : batchTest batch27 101 batch27Tabs[101] = true := by decide +kernel
theorem batch27Stage102 : batchTest batch27 102 batch27Tabs[102] = true := by decide +kernel
theorem batch27Stage103 : batchTest batch27 103 batch27Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
