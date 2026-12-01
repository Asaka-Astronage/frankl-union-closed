module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available25 : offerIn insideMenu offer25 = true := by decide +kernel
theorem available26 : offerIn insideMenu offer26 = true := by decide +kernel
theorem available27 : offerIn insideMenu offer27 = true := by decide +kernel
theorem available28 : offerIn insideMenu offer28 = true := by decide +kernel
theorem available29 : offerIn insideMenu offer29 = true := by decide +kernel

end Frankl.Clock0905.Data
