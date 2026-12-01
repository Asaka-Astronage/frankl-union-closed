module

public import Clock0905.TailData.Menu
public import Clock0905.MenuRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem available40 : offerIn insideMenu offer40 = true := by decide +kernel
theorem available41 : offerIn insideMenu offer41 = true := by decide +kernel
theorem available42 : offerIn insideMenu offer42 = true := by decide +kernel
theorem available43 : offerIn insideMenu offer43 = true := by decide +kernel
theorem available44 : offerIn insideMenu offer44 = true := by decide +kernel

end Frankl.Clock0905.Data
