module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def cell05Ids : List ℕ := [100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119]
private theorem cell05At100 : (cellOKAt) 100 = true := by decide +kernel
private theorem cell05At101 : (cellOKAt) 101 = true := by decide +kernel
private theorem cell05At102 : (cellOKAt) 102 = true := by decide +kernel
private theorem cell05At103 : (cellOKAt) 103 = true := by decide +kernel
private theorem cell05At104 : (cellOKAt) 104 = true := by decide +kernel
private theorem cell05At105 : (cellOKAt) 105 = true := by decide +kernel
private theorem cell05At106 : (cellOKAt) 106 = true := by decide +kernel
private theorem cell05At107 : (cellOKAt) 107 = true := by decide +kernel
private theorem cell05At108 : (cellOKAt) 108 = true := by decide +kernel
private theorem cell05At109 : (cellOKAt) 109 = true := by decide +kernel
private theorem cell05At110 : (cellOKAt) 110 = true := by decide +kernel
private theorem cell05At111 : (cellOKAt) 111 = true := by decide +kernel
private theorem cell05At112 : (cellOKAt) 112 = true := by decide +kernel
private theorem cell05At113 : (cellOKAt) 113 = true := by decide +kernel
private theorem cell05At114 : (cellOKAt) 114 = true := by decide +kernel
private theorem cell05At115 : (cellOKAt) 115 = true := by decide +kernel
private theorem cell05At116 : (cellOKAt) 116 = true := by decide +kernel
private theorem cell05At117 : (cellOKAt) 117 = true := by decide +kernel
private theorem cell05At118 : (cellOKAt) 118 = true := by decide +kernel
private theorem cell05At119 : (cellOKAt) 119 = true := by decide +kernel
theorem cell05Pass : cell05Ids.all (cellOKAt) = true := by
  simp only [cell05Ids,List.all_cons,List.all_nil,cell05At100,cell05At101,cell05At102,cell05At103,cell05At104,cell05At105,cell05At106,cell05At107,cell05At108,cell05At109,cell05At110,cell05At111,cell05At112,cell05At113,cell05At114,cell05At115,cell05At116,cell05At117,cell05At118,cell05At119,Bool.and_self]

end Frankl.Certificate.Data
