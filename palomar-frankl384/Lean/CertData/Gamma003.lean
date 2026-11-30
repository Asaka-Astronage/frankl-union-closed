module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma003Ids : List ℕ := [15,16,17,18,19]
private theorem gamma003At015 : (gammaTest 0) 15 = true := by decide +kernel
private theorem gamma003At016 : (gammaTest 0) 16 = true := by decide +kernel
private theorem gamma003At017 : (gammaTest 0) 17 = true := by decide +kernel
private theorem gamma003At018 : (gammaTest 0) 18 = true := by decide +kernel
private theorem gamma003At019 : (gammaTest 0) 19 = true := by decide +kernel
theorem gamma003Pass : gamma003Ids.all (gammaTest 0) = true := by
  simp only [gamma003Ids,List.all_cons,List.all_nil,gamma003At015,gamma003At016,gamma003At017,gamma003At018,gamma003At019,Bool.and_self]

end Frankl.Certificate.Data
