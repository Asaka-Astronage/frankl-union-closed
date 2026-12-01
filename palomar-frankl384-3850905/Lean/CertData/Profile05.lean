module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def profile05Ids : List ℕ := [100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119]
private theorem profile05At100 : (profileOKAt) 100 = true := by decide +kernel
private theorem profile05At101 : (profileOKAt) 101 = true := by decide +kernel
private theorem profile05At102 : (profileOKAt) 102 = true := by decide +kernel
private theorem profile05At103 : (profileOKAt) 103 = true := by decide +kernel
private theorem profile05At104 : (profileOKAt) 104 = true := by decide +kernel
private theorem profile05At105 : (profileOKAt) 105 = true := by decide +kernel
private theorem profile05At106 : (profileOKAt) 106 = true := by decide +kernel
private theorem profile05At107 : (profileOKAt) 107 = true := by decide +kernel
private theorem profile05At108 : (profileOKAt) 108 = true := by decide +kernel
private theorem profile05At109 : (profileOKAt) 109 = true := by decide +kernel
private theorem profile05At110 : (profileOKAt) 110 = true := by decide +kernel
private theorem profile05At111 : (profileOKAt) 111 = true := by decide +kernel
private theorem profile05At112 : (profileOKAt) 112 = true := by decide +kernel
private theorem profile05At113 : (profileOKAt) 113 = true := by decide +kernel
private theorem profile05At114 : (profileOKAt) 114 = true := by decide +kernel
private theorem profile05At115 : (profileOKAt) 115 = true := by decide +kernel
private theorem profile05At116 : (profileOKAt) 116 = true := by decide +kernel
private theorem profile05At117 : (profileOKAt) 117 = true := by decide +kernel
private theorem profile05At118 : (profileOKAt) 118 = true := by decide +kernel
private theorem profile05At119 : (profileOKAt) 119 = true := by decide +kernel
theorem profile05Pass : profile05Ids.all (profileOKAt) = true := by
  simp only [profile05Ids,List.all_cons,List.all_nil,profile05At100,profile05At101,profile05At102,profile05At103,profile05At104,profile05At105,profile05At106,profile05At107,profile05At108,profile05At109,profile05At110,profile05At111,profile05At112,profile05At113,profile05At114,profile05At115,profile05At116,profile05At117,profile05At118,profile05At119,Bool.and_self]

end Frankl.Certificate.Data
