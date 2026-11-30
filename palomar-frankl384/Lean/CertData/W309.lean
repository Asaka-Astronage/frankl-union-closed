module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w309Ids : List ℕ := [81,82,83,84,85,86,87,88,89]
private theorem w309At081Chunk00 : wChunk 3 81 0 = true := (Fast.chunk_eq 3 81 0).symm.trans (by decide +kernel)
private theorem w309At081Chunk01 : wChunk 3 81 1 = true := (Fast.chunk_eq 3 81 1).symm.trans (by decide +kernel)
private theorem w309At081Chunk02 : wChunk 3 81 2 = true := (Fast.chunk_eq 3 81 2).symm.trans (by decide +kernel)
private theorem w309At081Chunk03 : wChunk 3 81 3 = true := (Fast.chunk_eq 3 81 3).symm.trans (by decide +kernel)
private theorem w309At081Chunk04 : wChunk 3 81 4 = true := (Fast.chunk_eq 3 81 4).symm.trans (by decide +kernel)
private theorem w309At081Chunk05 : wChunk 3 81 5 = true := (Fast.chunk_eq 3 81 5).symm.trans (by decide +kernel)
private theorem w309At081Chunk06 : wChunk 3 81 6 = true := (Fast.chunk_eq 3 81 6).symm.trans (by decide +kernel)
private theorem w309At081Chunk07 : wChunk 3 81 7 = true := (Fast.chunk_eq 3 81 7).symm.trans (by decide +kernel)
private theorem w309At081 : (wTest 3) 81 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 3 81) = true
  simp only [List.all_cons,List.all_nil,w309At081Chunk00,w309At081Chunk01,w309At081Chunk02,w309At081Chunk03,w309At081Chunk04,w309At081Chunk05,w309At081Chunk06,w309At081Chunk07,Bool.and_self]
private theorem w309At082Chunk00 : wChunk 3 82 0 = true := (Fast.chunk_eq 3 82 0).symm.trans (by decide +kernel)
private theorem w309At082Chunk01 : wChunk 3 82 1 = true := (Fast.chunk_eq 3 82 1).symm.trans (by decide +kernel)
private theorem w309At082Chunk02 : wChunk 3 82 2 = true := (Fast.chunk_eq 3 82 2).symm.trans (by decide +kernel)
private theorem w309At082Chunk03 : wChunk 3 82 3 = true := (Fast.chunk_eq 3 82 3).symm.trans (by decide +kernel)
private theorem w309At082Chunk04 : wChunk 3 82 4 = true := (Fast.chunk_eq 3 82 4).symm.trans (by decide +kernel)
private theorem w309At082Chunk05 : wChunk 3 82 5 = true := (Fast.chunk_eq 3 82 5).symm.trans (by decide +kernel)
private theorem w309At082Chunk06 : wChunk 3 82 6 = true := (Fast.chunk_eq 3 82 6).symm.trans (by decide +kernel)
private theorem w309At082Chunk07 : wChunk 3 82 7 = true := (Fast.chunk_eq 3 82 7).symm.trans (by decide +kernel)
private theorem w309At082 : (wTest 3) 82 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 3 82) = true
  simp only [List.all_cons,List.all_nil,w309At082Chunk00,w309At082Chunk01,w309At082Chunk02,w309At082Chunk03,w309At082Chunk04,w309At082Chunk05,w309At082Chunk06,w309At082Chunk07,Bool.and_self]
private theorem w309At083Chunk00 : wChunk 3 83 0 = true := (Fast.chunk_eq 3 83 0).symm.trans (by decide +kernel)
private theorem w309At083Chunk01 : wChunk 3 83 1 = true := (Fast.chunk_eq 3 83 1).symm.trans (by decide +kernel)
private theorem w309At083Chunk02 : wChunk 3 83 2 = true := (Fast.chunk_eq 3 83 2).symm.trans (by decide +kernel)
private theorem w309At083Chunk03 : wChunk 3 83 3 = true := (Fast.chunk_eq 3 83 3).symm.trans (by decide +kernel)
private theorem w309At083Chunk04 : wChunk 3 83 4 = true := (Fast.chunk_eq 3 83 4).symm.trans (by decide +kernel)
private theorem w309At083Chunk05 : wChunk 3 83 5 = true := (Fast.chunk_eq 3 83 5).symm.trans (by decide +kernel)
private theorem w309At083Chunk06 : wChunk 3 83 6 = true := (Fast.chunk_eq 3 83 6).symm.trans (by decide +kernel)
private theorem w309At083Chunk07 : wChunk 3 83 7 = true := (Fast.chunk_eq 3 83 7).symm.trans (by decide +kernel)
private theorem w309At083 : (wTest 3) 83 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 3 83) = true
  simp only [List.all_cons,List.all_nil,w309At083Chunk00,w309At083Chunk01,w309At083Chunk02,w309At083Chunk03,w309At083Chunk04,w309At083Chunk05,w309At083Chunk06,w309At083Chunk07,Bool.and_self]
private theorem w309At084Chunk00 : wChunk 3 84 0 = true := (Fast.chunk_eq 3 84 0).symm.trans (by decide +kernel)
private theorem w309At084Chunk01 : wChunk 3 84 1 = true := (Fast.chunk_eq 3 84 1).symm.trans (by decide +kernel)
private theorem w309At084Chunk02 : wChunk 3 84 2 = true := (Fast.chunk_eq 3 84 2).symm.trans (by decide +kernel)
private theorem w309At084Chunk03 : wChunk 3 84 3 = true := (Fast.chunk_eq 3 84 3).symm.trans (by decide +kernel)
private theorem w309At084Chunk04 : wChunk 3 84 4 = true := (Fast.chunk_eq 3 84 4).symm.trans (by decide +kernel)
private theorem w309At084Chunk05 : wChunk 3 84 5 = true := (Fast.chunk_eq 3 84 5).symm.trans (by decide +kernel)
private theorem w309At084Chunk06 : wChunk 3 84 6 = true := (Fast.chunk_eq 3 84 6).symm.trans (by decide +kernel)
private theorem w309At084Chunk07 : wChunk 3 84 7 = true := (Fast.chunk_eq 3 84 7).symm.trans (by decide +kernel)
private theorem w309At084 : (wTest 3) 84 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 3 84) = true
  simp only [List.all_cons,List.all_nil,w309At084Chunk00,w309At084Chunk01,w309At084Chunk02,w309At084Chunk03,w309At084Chunk04,w309At084Chunk05,w309At084Chunk06,w309At084Chunk07,Bool.and_self]
private theorem w309At085Chunk00 : wChunk 3 85 0 = true := (Fast.chunk_eq 3 85 0).symm.trans (by decide +kernel)
private theorem w309At085Chunk01 : wChunk 3 85 1 = true := (Fast.chunk_eq 3 85 1).symm.trans (by decide +kernel)
private theorem w309At085Chunk02 : wChunk 3 85 2 = true := (Fast.chunk_eq 3 85 2).symm.trans (by decide +kernel)
private theorem w309At085Chunk03 : wChunk 3 85 3 = true := (Fast.chunk_eq 3 85 3).symm.trans (by decide +kernel)
private theorem w309At085Chunk04 : wChunk 3 85 4 = true := (Fast.chunk_eq 3 85 4).symm.trans (by decide +kernel)
private theorem w309At085Chunk05 : wChunk 3 85 5 = true := (Fast.chunk_eq 3 85 5).symm.trans (by decide +kernel)
private theorem w309At085Chunk06 : wChunk 3 85 6 = true := (Fast.chunk_eq 3 85 6).symm.trans (by decide +kernel)
private theorem w309At085 : (wTest 3) 85 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 85) = true
  simp only [List.all_cons,List.all_nil,w309At085Chunk00,w309At085Chunk01,w309At085Chunk02,w309At085Chunk03,w309At085Chunk04,w309At085Chunk05,w309At085Chunk06,Bool.and_self]
private theorem w309At086Chunk00 : wChunk 3 86 0 = true := (Fast.chunk_eq 3 86 0).symm.trans (by decide +kernel)
private theorem w309At086Chunk01 : wChunk 3 86 1 = true := (Fast.chunk_eq 3 86 1).symm.trans (by decide +kernel)
private theorem w309At086Chunk02 : wChunk 3 86 2 = true := (Fast.chunk_eq 3 86 2).symm.trans (by decide +kernel)
private theorem w309At086Chunk03 : wChunk 3 86 3 = true := (Fast.chunk_eq 3 86 3).symm.trans (by decide +kernel)
private theorem w309At086Chunk04 : wChunk 3 86 4 = true := (Fast.chunk_eq 3 86 4).symm.trans (by decide +kernel)
private theorem w309At086Chunk05 : wChunk 3 86 5 = true := (Fast.chunk_eq 3 86 5).symm.trans (by decide +kernel)
private theorem w309At086Chunk06 : wChunk 3 86 6 = true := (Fast.chunk_eq 3 86 6).symm.trans (by decide +kernel)
private theorem w309At086 : (wTest 3) 86 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 86) = true
  simp only [List.all_cons,List.all_nil,w309At086Chunk00,w309At086Chunk01,w309At086Chunk02,w309At086Chunk03,w309At086Chunk04,w309At086Chunk05,w309At086Chunk06,Bool.and_self]
private theorem w309At087Chunk00 : wChunk 3 87 0 = true := (Fast.chunk_eq 3 87 0).symm.trans (by decide +kernel)
private theorem w309At087Chunk01 : wChunk 3 87 1 = true := (Fast.chunk_eq 3 87 1).symm.trans (by decide +kernel)
private theorem w309At087Chunk02 : wChunk 3 87 2 = true := (Fast.chunk_eq 3 87 2).symm.trans (by decide +kernel)
private theorem w309At087Chunk03 : wChunk 3 87 3 = true := (Fast.chunk_eq 3 87 3).symm.trans (by decide +kernel)
private theorem w309At087Chunk04 : wChunk 3 87 4 = true := (Fast.chunk_eq 3 87 4).symm.trans (by decide +kernel)
private theorem w309At087Chunk05 : wChunk 3 87 5 = true := (Fast.chunk_eq 3 87 5).symm.trans (by decide +kernel)
private theorem w309At087Chunk06 : wChunk 3 87 6 = true := (Fast.chunk_eq 3 87 6).symm.trans (by decide +kernel)
private theorem w309At087 : (wTest 3) 87 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 87) = true
  simp only [List.all_cons,List.all_nil,w309At087Chunk00,w309At087Chunk01,w309At087Chunk02,w309At087Chunk03,w309At087Chunk04,w309At087Chunk05,w309At087Chunk06,Bool.and_self]
private theorem w309At088Chunk00 : wChunk 3 88 0 = true := (Fast.chunk_eq 3 88 0).symm.trans (by decide +kernel)
private theorem w309At088Chunk01 : wChunk 3 88 1 = true := (Fast.chunk_eq 3 88 1).symm.trans (by decide +kernel)
private theorem w309At088Chunk02 : wChunk 3 88 2 = true := (Fast.chunk_eq 3 88 2).symm.trans (by decide +kernel)
private theorem w309At088Chunk03 : wChunk 3 88 3 = true := (Fast.chunk_eq 3 88 3).symm.trans (by decide +kernel)
private theorem w309At088Chunk04 : wChunk 3 88 4 = true := (Fast.chunk_eq 3 88 4).symm.trans (by decide +kernel)
private theorem w309At088Chunk05 : wChunk 3 88 5 = true := (Fast.chunk_eq 3 88 5).symm.trans (by decide +kernel)
private theorem w309At088Chunk06 : wChunk 3 88 6 = true := (Fast.chunk_eq 3 88 6).symm.trans (by decide +kernel)
private theorem w309At088 : (wTest 3) 88 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 88) = true
  simp only [List.all_cons,List.all_nil,w309At088Chunk00,w309At088Chunk01,w309At088Chunk02,w309At088Chunk03,w309At088Chunk04,w309At088Chunk05,w309At088Chunk06,Bool.and_self]
private theorem w309At089Chunk00 : wChunk 3 89 0 = true := (Fast.chunk_eq 3 89 0).symm.trans (by decide +kernel)
private theorem w309At089Chunk01 : wChunk 3 89 1 = true := (Fast.chunk_eq 3 89 1).symm.trans (by decide +kernel)
private theorem w309At089Chunk02 : wChunk 3 89 2 = true := (Fast.chunk_eq 3 89 2).symm.trans (by decide +kernel)
private theorem w309At089Chunk03 : wChunk 3 89 3 = true := (Fast.chunk_eq 3 89 3).symm.trans (by decide +kernel)
private theorem w309At089Chunk04 : wChunk 3 89 4 = true := (Fast.chunk_eq 3 89 4).symm.trans (by decide +kernel)
private theorem w309At089Chunk05 : wChunk 3 89 5 = true := (Fast.chunk_eq 3 89 5).symm.trans (by decide +kernel)
private theorem w309At089Chunk06 : wChunk 3 89 6 = true := (Fast.chunk_eq 3 89 6).symm.trans (by decide +kernel)
private theorem w309At089 : (wTest 3) 89 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 89) = true
  simp only [List.all_cons,List.all_nil,w309At089Chunk00,w309At089Chunk01,w309At089Chunk02,w309At089Chunk03,w309At089Chunk04,w309At089Chunk05,w309At089Chunk06,Bool.and_self]
theorem w309Pass : w309Ids.all (wTest 3) = true := by
  simp only [w309Ids,List.all_cons,List.all_nil,w309At081,w309At082,w309At083,w309At084,w309At085,w309At086,w309At087,w309At088,w309At089,Bool.and_self]

end Frankl.Certificate.Data
