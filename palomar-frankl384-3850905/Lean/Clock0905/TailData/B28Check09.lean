module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage72 : batchTest batch28 72 batch28Tabs[72] = true := by decide +kernel
theorem batch28Stage73 : batchTest batch28 73 batch28Tabs[73] = true := by decide +kernel
theorem batch28Stage74 : batchTest batch28 74 batch28Tabs[74] = true := by decide +kernel
theorem batch28Stage75 : batchTest batch28 75 batch28Tabs[75] = true := by decide +kernel
theorem batch28Stage76 : batchTest batch28 76 batch28Tabs[76] = true := by decide +kernel
theorem batch28Stage77 : batchTest batch28 77 batch28Tabs[77] = true := by decide +kernel
theorem batch28Stage78 : batchTest batch28 78 batch28Tabs[78] = true := by decide +kernel
theorem batch28Stage79 : batchTest batch28 79 batch28Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
