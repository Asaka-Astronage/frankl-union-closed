module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage72 : batchTest batch17 72 batch17Tabs[72] = true := by decide +kernel
theorem batch17Stage73 : batchTest batch17 73 batch17Tabs[73] = true := by decide +kernel
theorem batch17Stage74 : batchTest batch17 74 batch17Tabs[74] = true := by decide +kernel
theorem batch17Stage75 : batchTest batch17 75 batch17Tabs[75] = true := by decide +kernel
theorem batch17Stage76 : batchTest batch17 76 batch17Tabs[76] = true := by decide +kernel
theorem batch17Stage77 : batchTest batch17 77 batch17Tabs[77] = true := by decide +kernel
theorem batch17Stage78 : batchTest batch17 78 batch17Tabs[78] = true := by decide +kernel
theorem batch17Stage79 : batchTest batch17 79 batch17Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
