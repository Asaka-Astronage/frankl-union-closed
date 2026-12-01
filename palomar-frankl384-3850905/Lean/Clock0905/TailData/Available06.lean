module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available30 : offerIn insideMenu offer30 = true := by decide +kernel
theorem available31 : offerIn insideMenu offer31 = true := by decide +kernel
theorem available32 : offerIn insideMenu offer32 = true := by decide +kernel
theorem available33 : offerIn insideMenu offer33 = true := by decide +kernel
theorem available34 : offerIn insideMenu offer34 = true := by decide +kernel

end Frankl.Clock0905.Data
