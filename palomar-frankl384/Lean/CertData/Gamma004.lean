module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma004Ids : List ℕ := [20,21,22]
private theorem gamma004At020 : (gammaTest 0) 20 = true := by decide +kernel
private theorem gamma004At021 : (gammaTest 0) 21 = true := by decide +kernel
private theorem gamma004At022 : (gammaTest 0) 22 = true := by decide +kernel
theorem gamma004Pass : gamma004Ids.all (gammaTest 0) = true := by
  simp only [gamma004Ids,List.all_cons,List.all_nil,gamma004At020,gamma004At021,gamma004At022,Bool.and_self]

end Frankl.Certificate.Data
