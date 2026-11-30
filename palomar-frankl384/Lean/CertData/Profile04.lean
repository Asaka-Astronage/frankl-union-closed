module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def profile04Ids : List ℕ := [80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99]
private theorem profile04At080 : (profileOKAt) 80 = true := by decide +kernel
private theorem profile04At081 : (profileOKAt) 81 = true := by decide +kernel
private theorem profile04At082 : (profileOKAt) 82 = true := by decide +kernel
private theorem profile04At083 : (profileOKAt) 83 = true := by decide +kernel
private theorem profile04At084 : (profileOKAt) 84 = true := by decide +kernel
private theorem profile04At085 : (profileOKAt) 85 = true := by decide +kernel
private theorem profile04At086 : (profileOKAt) 86 = true := by decide +kernel
private theorem profile04At087 : (profileOKAt) 87 = true := by decide +kernel
private theorem profile04At088 : (profileOKAt) 88 = true := by decide +kernel
private theorem profile04At089 : (profileOKAt) 89 = true := by decide +kernel
private theorem profile04At090 : (profileOKAt) 90 = true := by decide +kernel
private theorem profile04At091 : (profileOKAt) 91 = true := by decide +kernel
private theorem profile04At092 : (profileOKAt) 92 = true := by decide +kernel
private theorem profile04At093 : (profileOKAt) 93 = true := by decide +kernel
private theorem profile04At094 : (profileOKAt) 94 = true := by decide +kernel
private theorem profile04At095 : (profileOKAt) 95 = true := by decide +kernel
private theorem profile04At096 : (profileOKAt) 96 = true := by decide +kernel
private theorem profile04At097 : (profileOKAt) 97 = true := by decide +kernel
private theorem profile04At098 : (profileOKAt) 98 = true := by decide +kernel
private theorem profile04At099 : (profileOKAt) 99 = true := by decide +kernel
theorem profile04Pass : profile04Ids.all (profileOKAt) = true := by
  simp only [profile04Ids,List.all_cons,List.all_nil,profile04At080,profile04At081,profile04At082,profile04At083,profile04At084,profile04At085,profile04At086,profile04At087,profile04At088,profile04At089,profile04At090,profile04At091,profile04At092,profile04At093,profile04At094,profile04At095,profile04At096,profile04At097,profile04At098,profile04At099,Bool.and_self]

end Frankl.Certificate.Data
