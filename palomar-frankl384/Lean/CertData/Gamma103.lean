module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma103Ids : List ℕ := [15,16,17,18,19]
private theorem gamma103At015 : (gammaTest 1) 15 = true := by decide +kernel
private theorem gamma103At016 : (gammaTest 1) 16 = true := by decide +kernel
private theorem gamma103At017 : (gammaTest 1) 17 = true := by decide +kernel
private theorem gamma103At018 : (gammaTest 1) 18 = true := by decide +kernel
private theorem gamma103At019 : (gammaTest 1) 19 = true := by decide +kernel
theorem gamma103Pass : gamma103Ids.all (gammaTest 1) = true := by
  simp only [gamma103Ids,List.all_cons,List.all_nil,gamma103At015,gamma103At016,gamma103At017,gamma103At018,gamma103At019,Bool.and_self]

end Frankl.Certificate.Data
