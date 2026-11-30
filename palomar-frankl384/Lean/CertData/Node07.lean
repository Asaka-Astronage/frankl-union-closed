module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node07Ids : List ℕ := [140]
private theorem node07At140 : (nodeOKAt) 140 = true := by decide +kernel
theorem node07Pass : node07Ids.all (nodeOKAt) = true := by
  simp only [node07Ids,List.all_cons,List.all_nil,node07At140,Bool.and_self]

end Frankl.Certificate.Data
