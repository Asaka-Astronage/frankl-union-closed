module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma002Ids : List ℕ := [10,11,12,13,14]
private theorem gamma002At010 : (gammaTest 0) 10 = true := by decide +kernel
private theorem gamma002At011 : (gammaTest 0) 11 = true := by decide +kernel
private theorem gamma002At012 : (gammaTest 0) 12 = true := by decide +kernel
private theorem gamma002At013 : (gammaTest 0) 13 = true := by decide +kernel
private theorem gamma002At014 : (gammaTest 0) 14 = true := by decide +kernel
theorem gamma002Pass : gamma002Ids.all (gammaTest 0) = true := by
  simp only [gamma002Ids,List.all_cons,List.all_nil,gamma002At010,gamma002At011,gamma002At012,gamma002At013,gamma002At014,Bool.and_self]

end Frankl.Certificate.Data
