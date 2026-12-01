module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage72 : batchTest batch13 72 batch13Tabs[72] = true := by decide +kernel
theorem batch13Stage73 : batchTest batch13 73 batch13Tabs[73] = true := by decide +kernel
theorem batch13Stage74 : batchTest batch13 74 batch13Tabs[74] = true := by decide +kernel
theorem batch13Stage75 : batchTest batch13 75 batch13Tabs[75] = true := by decide +kernel
theorem batch13Stage76 : batchTest batch13 76 batch13Tabs[76] = true := by decide +kernel
theorem batch13Stage77 : batchTest batch13 77 batch13Tabs[77] = true := by decide +kernel
theorem batch13Stage78 : batchTest batch13 78 batch13Tabs[78] = true := by decide +kernel
theorem batch13Stage79 : batchTest batch13 79 batch13Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
