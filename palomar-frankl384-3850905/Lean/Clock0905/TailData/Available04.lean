module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available20 : offerIn insideMenu offer20 = true := by decide +kernel
theorem available21 : offerIn insideMenu offer21 = true := by decide +kernel
theorem available22 : offerIn insideMenu offer22 = true := by decide +kernel
theorem available23 : offerIn insideMenu offer23 = true := by decide +kernel
theorem available24 : offerIn insideMenu offer24 = true := by decide +kernel

end Frankl.Clock0905.Data
