module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available5 : offerIn insideMenu offer5 = true := by decide +kernel
theorem available6 : offerIn insideMenu offer6 = true := by decide +kernel
theorem available7 : offerIn insideMenu offer7 = true := by decide +kernel
theorem available8 : offerIn insideMenu offer8 = true := by decide +kernel
theorem available9 : offerIn insideMenu offer9 = true := by decide +kernel

end Frankl.Clock0905.Data
