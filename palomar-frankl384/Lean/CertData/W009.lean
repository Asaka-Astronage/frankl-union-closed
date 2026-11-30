module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w009Ids : List ℕ := [81,82,83,84,85,86,87,88,89]
private theorem w009At081Chunk00 : wChunk 0 81 0 = true := (Fast.chunk_eq 0 81 0).symm.trans (by decide +kernel)
private theorem w009At081Chunk01 : wChunk 0 81 1 = true := (Fast.chunk_eq 0 81 1).symm.trans (by decide +kernel)
private theorem w009At081Chunk02 : wChunk 0 81 2 = true := (Fast.chunk_eq 0 81 2).symm.trans (by decide +kernel)
private theorem w009At081Chunk03 : wChunk 0 81 3 = true := (Fast.chunk_eq 0 81 3).symm.trans (by decide +kernel)
private theorem w009At081Chunk04 : wChunk 0 81 4 = true := (Fast.chunk_eq 0 81 4).symm.trans (by decide +kernel)
private theorem w009At081Chunk05 : wChunk 0 81 5 = true := (Fast.chunk_eq 0 81 5).symm.trans (by decide +kernel)
private theorem w009At081Chunk06 : wChunk 0 81 6 = true := (Fast.chunk_eq 0 81 6).symm.trans (by decide +kernel)
private theorem w009At081Chunk07 : wChunk 0 81 7 = true := (Fast.chunk_eq 0 81 7).symm.trans (by decide +kernel)
private theorem w009At081 : (wTest 0) 81 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 81) = true
  simp only [List.all_cons,List.all_nil,w009At081Chunk00,w009At081Chunk01,w009At081Chunk02,w009At081Chunk03,w009At081Chunk04,w009At081Chunk05,w009At081Chunk06,w009At081Chunk07,Bool.and_self]
private theorem w009At082Chunk00 : wChunk 0 82 0 = true := (Fast.chunk_eq 0 82 0).symm.trans (by decide +kernel)
private theorem w009At082Chunk01 : wChunk 0 82 1 = true := (Fast.chunk_eq 0 82 1).symm.trans (by decide +kernel)
private theorem w009At082Chunk02 : wChunk 0 82 2 = true := (Fast.chunk_eq 0 82 2).symm.trans (by decide +kernel)
private theorem w009At082Chunk03 : wChunk 0 82 3 = true := (Fast.chunk_eq 0 82 3).symm.trans (by decide +kernel)
private theorem w009At082Chunk04 : wChunk 0 82 4 = true := (Fast.chunk_eq 0 82 4).symm.trans (by decide +kernel)
private theorem w009At082Chunk05 : wChunk 0 82 5 = true := (Fast.chunk_eq 0 82 5).symm.trans (by decide +kernel)
private theorem w009At082Chunk06 : wChunk 0 82 6 = true := (Fast.chunk_eq 0 82 6).symm.trans (by decide +kernel)
private theorem w009At082Chunk07 : wChunk 0 82 7 = true := (Fast.chunk_eq 0 82 7).symm.trans (by decide +kernel)
private theorem w009At082 : (wTest 0) 82 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 82) = true
  simp only [List.all_cons,List.all_nil,w009At082Chunk00,w009At082Chunk01,w009At082Chunk02,w009At082Chunk03,w009At082Chunk04,w009At082Chunk05,w009At082Chunk06,w009At082Chunk07,Bool.and_self]
private theorem w009At083Chunk00 : wChunk 0 83 0 = true := (Fast.chunk_eq 0 83 0).symm.trans (by decide +kernel)
private theorem w009At083Chunk01 : wChunk 0 83 1 = true := (Fast.chunk_eq 0 83 1).symm.trans (by decide +kernel)
private theorem w009At083Chunk02 : wChunk 0 83 2 = true := (Fast.chunk_eq 0 83 2).symm.trans (by decide +kernel)
private theorem w009At083Chunk03 : wChunk 0 83 3 = true := (Fast.chunk_eq 0 83 3).symm.trans (by decide +kernel)
private theorem w009At083Chunk04 : wChunk 0 83 4 = true := (Fast.chunk_eq 0 83 4).symm.trans (by decide +kernel)
private theorem w009At083Chunk05 : wChunk 0 83 5 = true := (Fast.chunk_eq 0 83 5).symm.trans (by decide +kernel)
private theorem w009At083Chunk06 : wChunk 0 83 6 = true := (Fast.chunk_eq 0 83 6).symm.trans (by decide +kernel)
private theorem w009At083Chunk07 : wChunk 0 83 7 = true := (Fast.chunk_eq 0 83 7).symm.trans (by decide +kernel)
private theorem w009At083 : (wTest 0) 83 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 83) = true
  simp only [List.all_cons,List.all_nil,w009At083Chunk00,w009At083Chunk01,w009At083Chunk02,w009At083Chunk03,w009At083Chunk04,w009At083Chunk05,w009At083Chunk06,w009At083Chunk07,Bool.and_self]
private theorem w009At084Chunk00 : wChunk 0 84 0 = true := (Fast.chunk_eq 0 84 0).symm.trans (by decide +kernel)
private theorem w009At084Chunk01 : wChunk 0 84 1 = true := (Fast.chunk_eq 0 84 1).symm.trans (by decide +kernel)
private theorem w009At084Chunk02 : wChunk 0 84 2 = true := (Fast.chunk_eq 0 84 2).symm.trans (by decide +kernel)
private theorem w009At084Chunk03 : wChunk 0 84 3 = true := (Fast.chunk_eq 0 84 3).symm.trans (by decide +kernel)
private theorem w009At084Chunk04 : wChunk 0 84 4 = true := (Fast.chunk_eq 0 84 4).symm.trans (by decide +kernel)
private theorem w009At084Chunk05 : wChunk 0 84 5 = true := (Fast.chunk_eq 0 84 5).symm.trans (by decide +kernel)
private theorem w009At084Chunk06 : wChunk 0 84 6 = true := (Fast.chunk_eq 0 84 6).symm.trans (by decide +kernel)
private theorem w009At084Chunk07 : wChunk 0 84 7 = true := (Fast.chunk_eq 0 84 7).symm.trans (by decide +kernel)
private theorem w009At084 : (wTest 0) 84 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 84) = true
  simp only [List.all_cons,List.all_nil,w009At084Chunk00,w009At084Chunk01,w009At084Chunk02,w009At084Chunk03,w009At084Chunk04,w009At084Chunk05,w009At084Chunk06,w009At084Chunk07,Bool.and_self]
private theorem w009At085Chunk00 : wChunk 0 85 0 = true := (Fast.chunk_eq 0 85 0).symm.trans (by decide +kernel)
private theorem w009At085Chunk01 : wChunk 0 85 1 = true := (Fast.chunk_eq 0 85 1).symm.trans (by decide +kernel)
private theorem w009At085Chunk02 : wChunk 0 85 2 = true := (Fast.chunk_eq 0 85 2).symm.trans (by decide +kernel)
private theorem w009At085Chunk03 : wChunk 0 85 3 = true := (Fast.chunk_eq 0 85 3).symm.trans (by decide +kernel)
private theorem w009At085Chunk04 : wChunk 0 85 4 = true := (Fast.chunk_eq 0 85 4).symm.trans (by decide +kernel)
private theorem w009At085Chunk05 : wChunk 0 85 5 = true := (Fast.chunk_eq 0 85 5).symm.trans (by decide +kernel)
private theorem w009At085Chunk06 : wChunk 0 85 6 = true := (Fast.chunk_eq 0 85 6).symm.trans (by decide +kernel)
private theorem w009At085 : (wTest 0) 85 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 85) = true
  simp only [List.all_cons,List.all_nil,w009At085Chunk00,w009At085Chunk01,w009At085Chunk02,w009At085Chunk03,w009At085Chunk04,w009At085Chunk05,w009At085Chunk06,Bool.and_self]
private theorem w009At086Chunk00 : wChunk 0 86 0 = true := (Fast.chunk_eq 0 86 0).symm.trans (by decide +kernel)
private theorem w009At086Chunk01 : wChunk 0 86 1 = true := (Fast.chunk_eq 0 86 1).symm.trans (by decide +kernel)
private theorem w009At086Chunk02 : wChunk 0 86 2 = true := (Fast.chunk_eq 0 86 2).symm.trans (by decide +kernel)
private theorem w009At086Chunk03 : wChunk 0 86 3 = true := (Fast.chunk_eq 0 86 3).symm.trans (by decide +kernel)
private theorem w009At086Chunk04 : wChunk 0 86 4 = true := (Fast.chunk_eq 0 86 4).symm.trans (by decide +kernel)
private theorem w009At086Chunk05 : wChunk 0 86 5 = true := (Fast.chunk_eq 0 86 5).symm.trans (by decide +kernel)
private theorem w009At086Chunk06 : wChunk 0 86 6 = true := (Fast.chunk_eq 0 86 6).symm.trans (by decide +kernel)
private theorem w009At086 : (wTest 0) 86 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 86) = true
  simp only [List.all_cons,List.all_nil,w009At086Chunk00,w009At086Chunk01,w009At086Chunk02,w009At086Chunk03,w009At086Chunk04,w009At086Chunk05,w009At086Chunk06,Bool.and_self]
private theorem w009At087Chunk00 : wChunk 0 87 0 = true := (Fast.chunk_eq 0 87 0).symm.trans (by decide +kernel)
private theorem w009At087Chunk01 : wChunk 0 87 1 = true := (Fast.chunk_eq 0 87 1).symm.trans (by decide +kernel)
private theorem w009At087Chunk02 : wChunk 0 87 2 = true := (Fast.chunk_eq 0 87 2).symm.trans (by decide +kernel)
private theorem w009At087Chunk03 : wChunk 0 87 3 = true := (Fast.chunk_eq 0 87 3).symm.trans (by decide +kernel)
private theorem w009At087Chunk04 : wChunk 0 87 4 = true := (Fast.chunk_eq 0 87 4).symm.trans (by decide +kernel)
private theorem w009At087Chunk05 : wChunk 0 87 5 = true := (Fast.chunk_eq 0 87 5).symm.trans (by decide +kernel)
private theorem w009At087Chunk06 : wChunk 0 87 6 = true := (Fast.chunk_eq 0 87 6).symm.trans (by decide +kernel)
private theorem w009At087 : (wTest 0) 87 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 87) = true
  simp only [List.all_cons,List.all_nil,w009At087Chunk00,w009At087Chunk01,w009At087Chunk02,w009At087Chunk03,w009At087Chunk04,w009At087Chunk05,w009At087Chunk06,Bool.and_self]
private theorem w009At088Chunk00 : wChunk 0 88 0 = true := (Fast.chunk_eq 0 88 0).symm.trans (by decide +kernel)
private theorem w009At088Chunk01 : wChunk 0 88 1 = true := (Fast.chunk_eq 0 88 1).symm.trans (by decide +kernel)
private theorem w009At088Chunk02 : wChunk 0 88 2 = true := (Fast.chunk_eq 0 88 2).symm.trans (by decide +kernel)
private theorem w009At088Chunk03 : wChunk 0 88 3 = true := (Fast.chunk_eq 0 88 3).symm.trans (by decide +kernel)
private theorem w009At088Chunk04 : wChunk 0 88 4 = true := (Fast.chunk_eq 0 88 4).symm.trans (by decide +kernel)
private theorem w009At088Chunk05 : wChunk 0 88 5 = true := (Fast.chunk_eq 0 88 5).symm.trans (by decide +kernel)
private theorem w009At088Chunk06 : wChunk 0 88 6 = true := (Fast.chunk_eq 0 88 6).symm.trans (by decide +kernel)
private theorem w009At088 : (wTest 0) 88 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 88) = true
  simp only [List.all_cons,List.all_nil,w009At088Chunk00,w009At088Chunk01,w009At088Chunk02,w009At088Chunk03,w009At088Chunk04,w009At088Chunk05,w009At088Chunk06,Bool.and_self]
private theorem w009At089Chunk00 : wChunk 0 89 0 = true := (Fast.chunk_eq 0 89 0).symm.trans (by decide +kernel)
private theorem w009At089Chunk01 : wChunk 0 89 1 = true := (Fast.chunk_eq 0 89 1).symm.trans (by decide +kernel)
private theorem w009At089Chunk02 : wChunk 0 89 2 = true := (Fast.chunk_eq 0 89 2).symm.trans (by decide +kernel)
private theorem w009At089Chunk03 : wChunk 0 89 3 = true := (Fast.chunk_eq 0 89 3).symm.trans (by decide +kernel)
private theorem w009At089Chunk04 : wChunk 0 89 4 = true := (Fast.chunk_eq 0 89 4).symm.trans (by decide +kernel)
private theorem w009At089Chunk05 : wChunk 0 89 5 = true := (Fast.chunk_eq 0 89 5).symm.trans (by decide +kernel)
private theorem w009At089Chunk06 : wChunk 0 89 6 = true := (Fast.chunk_eq 0 89 6).symm.trans (by decide +kernel)
private theorem w009At089 : (wTest 0) 89 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 89) = true
  simp only [List.all_cons,List.all_nil,w009At089Chunk00,w009At089Chunk01,w009At089Chunk02,w009At089Chunk03,w009At089Chunk04,w009At089Chunk05,w009At089Chunk06,Bool.and_self]
theorem w009Pass : w009Ids.all (wTest 0) = true := by
  simp only [w009Ids,List.all_cons,List.all_nil,w009At081,w009At082,w009At083,w009At084,w009At085,w009At086,w009At087,w009At088,w009At089,Bool.and_self]

end Frankl.Certificate.Data
