module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma000Ids : List ℕ := [0,1,2,3,4]
private theorem gamma000At000 : (gammaTest 0) 0 = true := by decide +kernel
private theorem gamma000At001 : (gammaTest 0) 1 = true := by decide +kernel
private theorem gamma000At002 : (gammaTest 0) 2 = true := by decide +kernel
private theorem gamma000At003 : (gammaTest 0) 3 = true := by decide +kernel
private theorem gamma000At004 : (gammaTest 0) 4 = true := by decide +kernel
theorem gamma000Pass : gamma000Ids.all (gammaTest 0) = true := by
  simp only [gamma000Ids,List.all_cons,List.all_nil,gamma000At000,gamma000At001,gamma000At002,gamma000At003,gamma000At004,Bool.and_self]

end Frankl.Certificate.Data
