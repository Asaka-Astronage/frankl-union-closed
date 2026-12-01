module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage96 : batchTest batch11 96 batch11Tabs[96] = true := by decide +kernel
theorem batch11Stage97 : batchTest batch11 97 batch11Tabs[97] = true := by decide +kernel
theorem batch11Stage98 : batchTest batch11 98 batch11Tabs[98] = true := by decide +kernel
theorem batch11Stage99 : batchTest batch11 99 batch11Tabs[99] = true := by decide +kernel
theorem batch11Stage100 : batchTest batch11 100 batch11Tabs[100] = true := by decide +kernel
theorem batch11Stage101 : batchTest batch11 101 batch11Tabs[101] = true := by decide +kernel
theorem batch11Stage102 : batchTest batch11 102 batch11Tabs[102] = true := by decide +kernel
theorem batch11Stage103 : batchTest batch11 103 batch11Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
