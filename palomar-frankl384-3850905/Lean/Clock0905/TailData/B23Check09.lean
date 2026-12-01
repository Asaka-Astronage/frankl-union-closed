module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage72 : batchTest batch23 72 batch23Tabs[72] = true := by decide +kernel
theorem batch23Stage73 : batchTest batch23 73 batch23Tabs[73] = true := by decide +kernel
theorem batch23Stage74 : batchTest batch23 74 batch23Tabs[74] = true := by decide +kernel
theorem batch23Stage75 : batchTest batch23 75 batch23Tabs[75] = true := by decide +kernel
theorem batch23Stage76 : batchTest batch23 76 batch23Tabs[76] = true := by decide +kernel
theorem batch23Stage77 : batchTest batch23 77 batch23Tabs[77] = true := by decide +kernel
theorem batch23Stage78 : batchTest batch23 78 batch23Tabs[78] = true := by decide +kernel
theorem batch23Stage79 : batchTest batch23 79 batch23Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
