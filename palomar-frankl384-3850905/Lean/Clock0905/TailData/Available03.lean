module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available15 : offerIn insideMenu offer15 = true := by decide +kernel
theorem available16 : offerIn insideMenu offer16 = true := by decide +kernel
theorem available17 : offerIn insideMenu offer17 = true := by decide +kernel
theorem available18 : offerIn insideMenu offer18 = true := by decide +kernel
theorem available19 : offerIn insideMenu offer19 = true := by decide +kernel

end Frankl.Clock0905.Data
