module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def cell04Ids : List ℕ := [80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99]
private theorem cell04At080 : (cellOKAt) 80 = true := by decide +kernel
private theorem cell04At081 : (cellOKAt) 81 = true := by decide +kernel
private theorem cell04At082 : (cellOKAt) 82 = true := by decide +kernel
private theorem cell04At083 : (cellOKAt) 83 = true := by decide +kernel
private theorem cell04At084 : (cellOKAt) 84 = true := by decide +kernel
private theorem cell04At085 : (cellOKAt) 85 = true := by decide +kernel
private theorem cell04At086 : (cellOKAt) 86 = true := by decide +kernel
private theorem cell04At087 : (cellOKAt) 87 = true := by decide +kernel
private theorem cell04At088 : (cellOKAt) 88 = true := by decide +kernel
private theorem cell04At089 : (cellOKAt) 89 = true := by decide +kernel
private theorem cell04At090 : (cellOKAt) 90 = true := by decide +kernel
private theorem cell04At091 : (cellOKAt) 91 = true := by decide +kernel
private theorem cell04At092 : (cellOKAt) 92 = true := by decide +kernel
private theorem cell04At093 : (cellOKAt) 93 = true := by decide +kernel
private theorem cell04At094 : (cellOKAt) 94 = true := by decide +kernel
private theorem cell04At095 : (cellOKAt) 95 = true := by decide +kernel
private theorem cell04At096 : (cellOKAt) 96 = true := by decide +kernel
private theorem cell04At097 : (cellOKAt) 97 = true := by decide +kernel
private theorem cell04At098 : (cellOKAt) 98 = true := by decide +kernel
private theorem cell04At099 : (cellOKAt) 99 = true := by decide +kernel
theorem cell04Pass : cell04Ids.all (cellOKAt) = true := by
  simp only [cell04Ids,List.all_cons,List.all_nil,cell04At080,cell04At081,cell04At082,cell04At083,cell04At084,cell04At085,cell04At086,cell04At087,cell04At088,cell04At089,cell04At090,cell04At091,cell04At092,cell04At093,cell04At094,cell04At095,cell04At096,cell04At097,cell04At098,cell04At099,Bool.and_self]

end Frankl.Certificate.Data
