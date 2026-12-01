module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available70 : offerIn insideMenu offer70 = true := by decide +kernel
theorem available71 : offerIn insideMenu offer71 = true := by decide +kernel
theorem available72 : offerIn insideMenu offer72 = true := by decide +kernel
theorem available73 : offerIn insideMenu offer73 = true := by decide +kernel
theorem available74 : offerIn insideMenu offer74 = true := by decide +kernel

end Frankl.Clock0905.Data
