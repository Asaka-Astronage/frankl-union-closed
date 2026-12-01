module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage96 : batchTest batch30 96 batch30Tabs[96] = true := by decide +kernel
theorem batch30Stage97 : batchTest batch30 97 batch30Tabs[97] = true := by decide +kernel
theorem batch30Stage98 : batchTest batch30 98 batch30Tabs[98] = true := by decide +kernel
theorem batch30Stage99 : batchTest batch30 99 batch30Tabs[99] = true := by decide +kernel
theorem batch30Stage100 : batchTest batch30 100 batch30Tabs[100] = true := by decide +kernel
theorem batch30Stage101 : batchTest batch30 101 batch30Tabs[101] = true := by decide +kernel
theorem batch30Stage102 : batchTest batch30 102 batch30Tabs[102] = true := by decide +kernel
theorem batch30Stage103 : batchTest batch30 103 batch30Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
