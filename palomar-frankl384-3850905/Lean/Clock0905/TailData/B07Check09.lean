module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage72 : batchTest batch7 72 batch7Tabs[72] = true := by decide +kernel
theorem batch7Stage73 : batchTest batch7 73 batch7Tabs[73] = true := by decide +kernel
theorem batch7Stage74 : batchTest batch7 74 batch7Tabs[74] = true := by decide +kernel
theorem batch7Stage75 : batchTest batch7 75 batch7Tabs[75] = true := by decide +kernel
theorem batch7Stage76 : batchTest batch7 76 batch7Tabs[76] = true := by decide +kernel
theorem batch7Stage77 : batchTest batch7 77 batch7Tabs[77] = true := by decide +kernel
theorem batch7Stage78 : batchTest batch7 78 batch7Tabs[78] = true := by decide +kernel
theorem batch7Stage79 : batchTest batch7 79 batch7Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
