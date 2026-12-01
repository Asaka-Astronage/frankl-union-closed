module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node04Ids : List ℕ := [80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99]
private theorem node04At080 : (nodeOKAt) 80 = true := by decide +kernel
private theorem node04At081 : (nodeOKAt) 81 = true := by decide +kernel
private theorem node04At082 : (nodeOKAt) 82 = true := by decide +kernel
private theorem node04At083 : (nodeOKAt) 83 = true := by decide +kernel
private theorem node04At084 : (nodeOKAt) 84 = true := by decide +kernel
private theorem node04At085 : (nodeOKAt) 85 = true := by decide +kernel
private theorem node04At086 : (nodeOKAt) 86 = true := by decide +kernel
private theorem node04At087 : (nodeOKAt) 87 = true := by decide +kernel
private theorem node04At088 : (nodeOKAt) 88 = true := by decide +kernel
private theorem node04At089 : (nodeOKAt) 89 = true := by decide +kernel
private theorem node04At090 : (nodeOKAt) 90 = true := by decide +kernel
private theorem node04At091 : (nodeOKAt) 91 = true := by decide +kernel
private theorem node04At092 : (nodeOKAt) 92 = true := by decide +kernel
private theorem node04At093 : (nodeOKAt) 93 = true := by decide +kernel
private theorem node04At094 : (nodeOKAt) 94 = true := by decide +kernel
private theorem node04At095 : (nodeOKAt) 95 = true := by decide +kernel
private theorem node04At096 : (nodeOKAt) 96 = true := by decide +kernel
private theorem node04At097 : (nodeOKAt) 97 = true := by decide +kernel
private theorem node04At098 : (nodeOKAt) 98 = true := by decide +kernel
private theorem node04At099 : (nodeOKAt) 99 = true := by decide +kernel
theorem node04Pass : node04Ids.all (nodeOKAt) = true := by
  simp only [node04Ids,List.all_cons,List.all_nil,node04At080,node04At081,node04At082,node04At083,node04At084,node04At085,node04At086,node04At087,node04At088,node04At089,node04At090,node04At091,node04At092,node04At093,node04At094,node04At095,node04At096,node04At097,node04At098,node04At099,Bool.and_self]

end Frankl.Certificate.Data
