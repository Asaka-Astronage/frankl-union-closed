module

public import CertData.Gamma000
public import CertData.Gamma001
public import CertData.Gamma002
public import CertData.Gamma003
public import CertData.Gamma004

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem gamma0All : (List.range 23).all (gammaTest 0) = true := by
  rw [show List.range 23 = gamma000Ids ++ gamma001Ids ++ gamma002Ids ++ gamma003Ids ++ gamma004Ids by decide +kernel]
  simp only [List.all_append,gamma000Pass,gamma001Pass,gamma002Pass,gamma003Pass,gamma004Pass, Bool.and_self]

end Frankl.Certificate.Data
