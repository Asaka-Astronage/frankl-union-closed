module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage96 : batchTest batch22 96 batch22Tabs[96] = true := by decide +kernel
theorem batch22Stage97 : batchTest batch22 97 batch22Tabs[97] = true := by decide +kernel
theorem batch22Stage98 : batchTest batch22 98 batch22Tabs[98] = true := by decide +kernel
theorem batch22Stage99 : batchTest batch22 99 batch22Tabs[99] = true := by decide +kernel
theorem batch22Stage100 : batchTest batch22 100 batch22Tabs[100] = true := by decide +kernel
theorem batch22Stage101 : batchTest batch22 101 batch22Tabs[101] = true := by decide +kernel
theorem batch22Stage102 : batchTest batch22 102 batch22Tabs[102] = true := by decide +kernel
theorem batch22Stage103 : batchTest batch22 103 batch22Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
