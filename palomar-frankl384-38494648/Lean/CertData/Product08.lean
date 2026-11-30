module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product08Ids : List ℕ := [96,97,98,99,100,101,102,103,104,105,106,107]
private theorem product08At096 : (productOKAt) 96 = true := by decide +kernel
private theorem product08At097 : (productOKAt) 97 = true := by decide +kernel
private theorem product08At098 : (productOKAt) 98 = true := by decide +kernel
private theorem product08At099 : (productOKAt) 99 = true := by decide +kernel
private theorem product08At100 : (productOKAt) 100 = true := by decide +kernel
private theorem product08At101 : (productOKAt) 101 = true := by decide +kernel
private theorem product08At102 : (productOKAt) 102 = true := by decide +kernel
private theorem product08At103 : (productOKAt) 103 = true := by decide +kernel
private theorem product08At104 : (productOKAt) 104 = true := by decide +kernel
private theorem product08At105 : (productOKAt) 105 = true := by decide +kernel
private theorem product08At106 : (productOKAt) 106 = true := by decide +kernel
private theorem product08At107 : (productOKAt) 107 = true := by decide +kernel
theorem product08Pass : product08Ids.all (productOKAt) = true := by
  simp only [product08Ids,List.all_cons,List.all_nil,product08At096,product08At097,product08At098,product08At099,product08At100,product08At101,product08At102,product08At103,product08At104,product08At105,product08At106,product08At107,Bool.and_self]

end Frankl.Certificate.Data
