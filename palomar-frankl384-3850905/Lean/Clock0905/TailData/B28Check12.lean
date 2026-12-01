module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage96 : batchTest batch28 96 batch28Tabs[96] = true := by decide +kernel
theorem batch28Stage97 : batchTest batch28 97 batch28Tabs[97] = true := by decide +kernel
theorem batch28Stage98 : batchTest batch28 98 batch28Tabs[98] = true := by decide +kernel
theorem batch28Stage99 : batchTest batch28 99 batch28Tabs[99] = true := by decide +kernel
theorem batch28Stage100 : batchTest batch28 100 batch28Tabs[100] = true := by decide +kernel
theorem batch28Stage101 : batchTest batch28 101 batch28Tabs[101] = true := by decide +kernel
theorem batch28Stage102 : batchTest batch28 102 batch28Tabs[102] = true := by decide +kernel
theorem batch28Stage103 : batchTest batch28 103 batch28Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
