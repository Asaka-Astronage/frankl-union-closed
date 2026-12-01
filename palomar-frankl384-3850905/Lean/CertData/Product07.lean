module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product07Ids : List ℕ := [84,85,86,87,88,89,90,91,92,93,94,95]
private theorem product07At084 : (productOKAt) 84 = true := by decide +kernel
private theorem product07At085 : (productOKAt) 85 = true := by decide +kernel
private theorem product07At086 : (productOKAt) 86 = true := by decide +kernel
private theorem product07At087 : (productOKAt) 87 = true := by decide +kernel
private theorem product07At088 : (productOKAt) 88 = true := by decide +kernel
private theorem product07At089 : (productOKAt) 89 = true := by decide +kernel
private theorem product07At090 : (productOKAt) 90 = true := by decide +kernel
private theorem product07At091 : (productOKAt) 91 = true := by decide +kernel
private theorem product07At092 : (productOKAt) 92 = true := by decide +kernel
private theorem product07At093 : (productOKAt) 93 = true := by decide +kernel
private theorem product07At094 : (productOKAt) 94 = true := by decide +kernel
private theorem product07At095 : (productOKAt) 95 = true := by decide +kernel
theorem product07Pass : product07Ids.all (productOKAt) = true := by
  simp only [product07Ids,List.all_cons,List.all_nil,product07At084,product07At085,product07At086,product07At087,product07At088,product07At089,product07At090,product07At091,product07At092,product07At093,product07At094,product07At095,Bool.and_self]

end Frankl.Certificate.Data
