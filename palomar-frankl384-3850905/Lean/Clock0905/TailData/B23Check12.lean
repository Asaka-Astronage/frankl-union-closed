module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage96 : batchTest batch23 96 batch23Tabs[96] = true := by decide +kernel
theorem batch23Stage97 : batchTest batch23 97 batch23Tabs[97] = true := by decide +kernel
theorem batch23Stage98 : batchTest batch23 98 batch23Tabs[98] = true := by decide +kernel
theorem batch23Stage99 : batchTest batch23 99 batch23Tabs[99] = true := by decide +kernel
theorem batch23Stage100 : batchTest batch23 100 batch23Tabs[100] = true := by decide +kernel
theorem batch23Stage101 : batchTest batch23 101 batch23Tabs[101] = true := by decide +kernel
theorem batch23Stage102 : batchTest batch23 102 batch23Tabs[102] = true := by decide +kernel
theorem batch23Stage103 : batchTest batch23 103 batch23Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
