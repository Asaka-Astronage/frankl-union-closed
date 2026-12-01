module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage72 : batchTest batch9 72 batch9Tabs[72] = true := by decide +kernel
theorem batch9Stage73 : batchTest batch9 73 batch9Tabs[73] = true := by decide +kernel
theorem batch9Stage74 : batchTest batch9 74 batch9Tabs[74] = true := by decide +kernel
theorem batch9Stage75 : batchTest batch9 75 batch9Tabs[75] = true := by decide +kernel
theorem batch9Stage76 : batchTest batch9 76 batch9Tabs[76] = true := by decide +kernel
theorem batch9Stage77 : batchTest batch9 77 batch9Tabs[77] = true := by decide +kernel
theorem batch9Stage78 : batchTest batch9 78 batch9Tabs[78] = true := by decide +kernel
theorem batch9Stage79 : batchTest batch9 79 batch9Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
