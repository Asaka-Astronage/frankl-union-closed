module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available10 : offerIn insideMenu offer10 = true := by decide +kernel
theorem available11 : offerIn insideMenu offer11 = true := by decide +kernel
theorem available12 : offerIn insideMenu offer12 = true := by decide +kernel
theorem available13 : offerIn insideMenu offer13 = true := by decide +kernel
theorem available14 : offerIn insideMenu offer14 = true := by decide +kernel

end Frankl.Clock0905.Data
