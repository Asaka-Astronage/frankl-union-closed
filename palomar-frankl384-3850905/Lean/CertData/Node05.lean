module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node05Ids : List ℕ := [100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119]
private theorem node05At100 : (nodeOKAt) 100 = true := by decide +kernel
private theorem node05At101 : (nodeOKAt) 101 = true := by decide +kernel
private theorem node05At102 : (nodeOKAt) 102 = true := by decide +kernel
private theorem node05At103 : (nodeOKAt) 103 = true := by decide +kernel
private theorem node05At104 : (nodeOKAt) 104 = true := by decide +kernel
private theorem node05At105 : (nodeOKAt) 105 = true := by decide +kernel
private theorem node05At106 : (nodeOKAt) 106 = true := by decide +kernel
private theorem node05At107 : (nodeOKAt) 107 = true := by decide +kernel
private theorem node05At108 : (nodeOKAt) 108 = true := by decide +kernel
private theorem node05At109 : (nodeOKAt) 109 = true := by decide +kernel
private theorem node05At110 : (nodeOKAt) 110 = true := by decide +kernel
private theorem node05At111 : (nodeOKAt) 111 = true := by decide +kernel
private theorem node05At112 : (nodeOKAt) 112 = true := by decide +kernel
private theorem node05At113 : (nodeOKAt) 113 = true := by decide +kernel
private theorem node05At114 : (nodeOKAt) 114 = true := by decide +kernel
private theorem node05At115 : (nodeOKAt) 115 = true := by decide +kernel
private theorem node05At116 : (nodeOKAt) 116 = true := by decide +kernel
private theorem node05At117 : (nodeOKAt) 117 = true := by decide +kernel
private theorem node05At118 : (nodeOKAt) 118 = true := by decide +kernel
private theorem node05At119 : (nodeOKAt) 119 = true := by decide +kernel
theorem node05Pass : node05Ids.all (nodeOKAt) = true := by
  simp only [node05Ids,List.all_cons,List.all_nil,node05At100,node05At101,node05At102,node05At103,node05At104,node05At105,node05At106,node05At107,node05At108,node05At109,node05At110,node05At111,node05At112,node05At113,node05At114,node05At115,node05At116,node05At117,node05At118,node05At119,Bool.and_self]

end Frankl.Certificate.Data
