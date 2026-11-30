module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma203Ids : List ℕ := [15,16,17,18,19]
private theorem gamma203At015 : (gammaTest 2) 15 = true := by decide +kernel
private theorem gamma203At016 : (gammaTest 2) 16 = true := by decide +kernel
private theorem gamma203At017 : (gammaTest 2) 17 = true := by decide +kernel
private theorem gamma203At018 : (gammaTest 2) 18 = true := by decide +kernel
private theorem gamma203At019 : (gammaTest 2) 19 = true := by decide +kernel
theorem gamma203Pass : gamma203Ids.all (gammaTest 2) = true := by
  simp only [gamma203Ids,List.all_cons,List.all_nil,gamma203At015,gamma203At016,gamma203At017,gamma203At018,gamma203At019,Bool.and_self]

end Frankl.Certificate.Data
