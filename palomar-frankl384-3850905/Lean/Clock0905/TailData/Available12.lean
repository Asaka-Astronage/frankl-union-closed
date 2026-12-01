module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available60 : offerIn insideMenu offer60 = true := by decide +kernel
theorem available61 : offerIn insideMenu offer61 = true := by decide +kernel
theorem available62 : offerIn insideMenu offer62 = true := by decide +kernel
theorem available63 : offerIn insideMenu offer63 = true := by decide +kernel
theorem available64 : offerIn insideMenu offer64 = true := by decide +kernel

end Frankl.Clock0905.Data
