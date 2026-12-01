module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage72 : batchTest batch27 72 batch27Tabs[72] = true := by decide +kernel
theorem batch27Stage73 : batchTest batch27 73 batch27Tabs[73] = true := by decide +kernel
theorem batch27Stage74 : batchTest batch27 74 batch27Tabs[74] = true := by decide +kernel
theorem batch27Stage75 : batchTest batch27 75 batch27Tabs[75] = true := by decide +kernel
theorem batch27Stage76 : batchTest batch27 76 batch27Tabs[76] = true := by decide +kernel
theorem batch27Stage77 : batchTest batch27 77 batch27Tabs[77] = true := by decide +kernel
theorem batch27Stage78 : batchTest batch27 78 batch27Tabs[78] = true := by decide +kernel
theorem batch27Stage79 : batchTest batch27 79 batch27Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
