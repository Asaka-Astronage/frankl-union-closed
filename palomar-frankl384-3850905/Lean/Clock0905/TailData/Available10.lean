module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available50 : offerIn insideMenu offer50 = true := by decide +kernel
theorem available51 : offerIn insideMenu offer51 = true := by decide +kernel
theorem available52 : offerIn insideMenu offer52 = true := by decide +kernel
theorem available53 : offerIn insideMenu offer53 = true := by decide +kernel
theorem available54 : offerIn insideMenu offer54 = true := by decide +kernel

end Frankl.Clock0905.Data
