module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage72 : batchTest batch26 72 batch26Tabs[72] = true := by decide +kernel
theorem batch26Stage73 : batchTest batch26 73 batch26Tabs[73] = true := by decide +kernel
theorem batch26Stage74 : batchTest batch26 74 batch26Tabs[74] = true := by decide +kernel
theorem batch26Stage75 : batchTest batch26 75 batch26Tabs[75] = true := by decide +kernel
theorem batch26Stage76 : batchTest batch26 76 batch26Tabs[76] = true := by decide +kernel
theorem batch26Stage77 : batchTest batch26 77 batch26Tabs[77] = true := by decide +kernel
theorem batch26Stage78 : batchTest batch26 78 batch26Tabs[78] = true := by decide +kernel
theorem batch26Stage79 : batchTest batch26 79 batch26Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
