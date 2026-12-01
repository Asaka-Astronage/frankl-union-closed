module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available0 : offerIn insideMenu offer0 = true := by decide +kernel
theorem available1 : offerIn insideMenu offer1 = true := by decide +kernel
theorem available2 : offerIn insideMenu offer2 = true := by decide +kernel
theorem available3 : offerIn insideMenu offer3 = true := by decide +kernel
theorem available4 : offerIn insideMenu offer4 = true := by decide +kernel

end Frankl.Clock0905.Data
