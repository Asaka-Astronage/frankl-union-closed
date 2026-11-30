module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w109Ids : List ℕ := [81,82,83,84,85,86,87,88,89]
private theorem w109At081Chunk00 : wChunk 1 81 0 = true := (Fast.chunk_eq 1 81 0).symm.trans (by decide +kernel)
private theorem w109At081Chunk01 : wChunk 1 81 1 = true := (Fast.chunk_eq 1 81 1).symm.trans (by decide +kernel)
private theorem w109At081Chunk02 : wChunk 1 81 2 = true := (Fast.chunk_eq 1 81 2).symm.trans (by decide +kernel)
private theorem w109At081Chunk03 : wChunk 1 81 3 = true := (Fast.chunk_eq 1 81 3).symm.trans (by decide +kernel)
private theorem w109At081Chunk04 : wChunk 1 81 4 = true := (Fast.chunk_eq 1 81 4).symm.trans (by decide +kernel)
private theorem w109At081Chunk05 : wChunk 1 81 5 = true := (Fast.chunk_eq 1 81 5).symm.trans (by decide +kernel)
private theorem w109At081Chunk06 : wChunk 1 81 6 = true := (Fast.chunk_eq 1 81 6).symm.trans (by decide +kernel)
private theorem w109At081Chunk07 : wChunk 1 81 7 = true := (Fast.chunk_eq 1 81 7).symm.trans (by decide +kernel)
private theorem w109At081 : (wTest 1) 81 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 81) = true
  simp only [List.all_cons,List.all_nil,w109At081Chunk00,w109At081Chunk01,w109At081Chunk02,w109At081Chunk03,w109At081Chunk04,w109At081Chunk05,w109At081Chunk06,w109At081Chunk07,Bool.and_self]
private theorem w109At082Chunk00 : wChunk 1 82 0 = true := (Fast.chunk_eq 1 82 0).symm.trans (by decide +kernel)
private theorem w109At082Chunk01 : wChunk 1 82 1 = true := (Fast.chunk_eq 1 82 1).symm.trans (by decide +kernel)
private theorem w109At082Chunk02 : wChunk 1 82 2 = true := (Fast.chunk_eq 1 82 2).symm.trans (by decide +kernel)
private theorem w109At082Chunk03 : wChunk 1 82 3 = true := (Fast.chunk_eq 1 82 3).symm.trans (by decide +kernel)
private theorem w109At082Chunk04 : wChunk 1 82 4 = true := (Fast.chunk_eq 1 82 4).symm.trans (by decide +kernel)
private theorem w109At082Chunk05 : wChunk 1 82 5 = true := (Fast.chunk_eq 1 82 5).symm.trans (by decide +kernel)
private theorem w109At082Chunk06 : wChunk 1 82 6 = true := (Fast.chunk_eq 1 82 6).symm.trans (by decide +kernel)
private theorem w109At082Chunk07 : wChunk 1 82 7 = true := (Fast.chunk_eq 1 82 7).symm.trans (by decide +kernel)
private theorem w109At082 : (wTest 1) 82 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 82) = true
  simp only [List.all_cons,List.all_nil,w109At082Chunk00,w109At082Chunk01,w109At082Chunk02,w109At082Chunk03,w109At082Chunk04,w109At082Chunk05,w109At082Chunk06,w109At082Chunk07,Bool.and_self]
private theorem w109At083Chunk00 : wChunk 1 83 0 = true := (Fast.chunk_eq 1 83 0).symm.trans (by decide +kernel)
private theorem w109At083Chunk01 : wChunk 1 83 1 = true := (Fast.chunk_eq 1 83 1).symm.trans (by decide +kernel)
private theorem w109At083Chunk02 : wChunk 1 83 2 = true := (Fast.chunk_eq 1 83 2).symm.trans (by decide +kernel)
private theorem w109At083Chunk03 : wChunk 1 83 3 = true := (Fast.chunk_eq 1 83 3).symm.trans (by decide +kernel)
private theorem w109At083Chunk04 : wChunk 1 83 4 = true := (Fast.chunk_eq 1 83 4).symm.trans (by decide +kernel)
private theorem w109At083Chunk05 : wChunk 1 83 5 = true := (Fast.chunk_eq 1 83 5).symm.trans (by decide +kernel)
private theorem w109At083Chunk06 : wChunk 1 83 6 = true := (Fast.chunk_eq 1 83 6).symm.trans (by decide +kernel)
private theorem w109At083Chunk07 : wChunk 1 83 7 = true := (Fast.chunk_eq 1 83 7).symm.trans (by decide +kernel)
private theorem w109At083 : (wTest 1) 83 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 83) = true
  simp only [List.all_cons,List.all_nil,w109At083Chunk00,w109At083Chunk01,w109At083Chunk02,w109At083Chunk03,w109At083Chunk04,w109At083Chunk05,w109At083Chunk06,w109At083Chunk07,Bool.and_self]
private theorem w109At084Chunk00 : wChunk 1 84 0 = true := (Fast.chunk_eq 1 84 0).symm.trans (by decide +kernel)
private theorem w109At084Chunk01 : wChunk 1 84 1 = true := (Fast.chunk_eq 1 84 1).symm.trans (by decide +kernel)
private theorem w109At084Chunk02 : wChunk 1 84 2 = true := (Fast.chunk_eq 1 84 2).symm.trans (by decide +kernel)
private theorem w109At084Chunk03 : wChunk 1 84 3 = true := (Fast.chunk_eq 1 84 3).symm.trans (by decide +kernel)
private theorem w109At084Chunk04 : wChunk 1 84 4 = true := (Fast.chunk_eq 1 84 4).symm.trans (by decide +kernel)
private theorem w109At084Chunk05 : wChunk 1 84 5 = true := (Fast.chunk_eq 1 84 5).symm.trans (by decide +kernel)
private theorem w109At084Chunk06 : wChunk 1 84 6 = true := (Fast.chunk_eq 1 84 6).symm.trans (by decide +kernel)
private theorem w109At084Chunk07 : wChunk 1 84 7 = true := (Fast.chunk_eq 1 84 7).symm.trans (by decide +kernel)
private theorem w109At084 : (wTest 1) 84 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 84) = true
  simp only [List.all_cons,List.all_nil,w109At084Chunk00,w109At084Chunk01,w109At084Chunk02,w109At084Chunk03,w109At084Chunk04,w109At084Chunk05,w109At084Chunk06,w109At084Chunk07,Bool.and_self]
private theorem w109At085Chunk00 : wChunk 1 85 0 = true := (Fast.chunk_eq 1 85 0).symm.trans (by decide +kernel)
private theorem w109At085Chunk01 : wChunk 1 85 1 = true := (Fast.chunk_eq 1 85 1).symm.trans (by decide +kernel)
private theorem w109At085Chunk02 : wChunk 1 85 2 = true := (Fast.chunk_eq 1 85 2).symm.trans (by decide +kernel)
private theorem w109At085Chunk03 : wChunk 1 85 3 = true := (Fast.chunk_eq 1 85 3).symm.trans (by decide +kernel)
private theorem w109At085Chunk04 : wChunk 1 85 4 = true := (Fast.chunk_eq 1 85 4).symm.trans (by decide +kernel)
private theorem w109At085Chunk05 : wChunk 1 85 5 = true := (Fast.chunk_eq 1 85 5).symm.trans (by decide +kernel)
private theorem w109At085Chunk06 : wChunk 1 85 6 = true := (Fast.chunk_eq 1 85 6).symm.trans (by decide +kernel)
private theorem w109At085 : (wTest 1) 85 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 85) = true
  simp only [List.all_cons,List.all_nil,w109At085Chunk00,w109At085Chunk01,w109At085Chunk02,w109At085Chunk03,w109At085Chunk04,w109At085Chunk05,w109At085Chunk06,Bool.and_self]
private theorem w109At086Chunk00 : wChunk 1 86 0 = true := (Fast.chunk_eq 1 86 0).symm.trans (by decide +kernel)
private theorem w109At086Chunk01 : wChunk 1 86 1 = true := (Fast.chunk_eq 1 86 1).symm.trans (by decide +kernel)
private theorem w109At086Chunk02 : wChunk 1 86 2 = true := (Fast.chunk_eq 1 86 2).symm.trans (by decide +kernel)
private theorem w109At086Chunk03 : wChunk 1 86 3 = true := (Fast.chunk_eq 1 86 3).symm.trans (by decide +kernel)
private theorem w109At086Chunk04 : wChunk 1 86 4 = true := (Fast.chunk_eq 1 86 4).symm.trans (by decide +kernel)
private theorem w109At086Chunk05 : wChunk 1 86 5 = true := (Fast.chunk_eq 1 86 5).symm.trans (by decide +kernel)
private theorem w109At086Chunk06 : wChunk 1 86 6 = true := (Fast.chunk_eq 1 86 6).symm.trans (by decide +kernel)
private theorem w109At086 : (wTest 1) 86 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 86) = true
  simp only [List.all_cons,List.all_nil,w109At086Chunk00,w109At086Chunk01,w109At086Chunk02,w109At086Chunk03,w109At086Chunk04,w109At086Chunk05,w109At086Chunk06,Bool.and_self]
private theorem w109At087Chunk00 : wChunk 1 87 0 = true := (Fast.chunk_eq 1 87 0).symm.trans (by decide +kernel)
private theorem w109At087Chunk01 : wChunk 1 87 1 = true := (Fast.chunk_eq 1 87 1).symm.trans (by decide +kernel)
private theorem w109At087Chunk02 : wChunk 1 87 2 = true := (Fast.chunk_eq 1 87 2).symm.trans (by decide +kernel)
private theorem w109At087Chunk03 : wChunk 1 87 3 = true := (Fast.chunk_eq 1 87 3).symm.trans (by decide +kernel)
private theorem w109At087Chunk04 : wChunk 1 87 4 = true := (Fast.chunk_eq 1 87 4).symm.trans (by decide +kernel)
private theorem w109At087Chunk05 : wChunk 1 87 5 = true := (Fast.chunk_eq 1 87 5).symm.trans (by decide +kernel)
private theorem w109At087Chunk06 : wChunk 1 87 6 = true := (Fast.chunk_eq 1 87 6).symm.trans (by decide +kernel)
private theorem w109At087 : (wTest 1) 87 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 87) = true
  simp only [List.all_cons,List.all_nil,w109At087Chunk00,w109At087Chunk01,w109At087Chunk02,w109At087Chunk03,w109At087Chunk04,w109At087Chunk05,w109At087Chunk06,Bool.and_self]
private theorem w109At088Chunk00 : wChunk 1 88 0 = true := (Fast.chunk_eq 1 88 0).symm.trans (by decide +kernel)
private theorem w109At088Chunk01 : wChunk 1 88 1 = true := (Fast.chunk_eq 1 88 1).symm.trans (by decide +kernel)
private theorem w109At088Chunk02 : wChunk 1 88 2 = true := (Fast.chunk_eq 1 88 2).symm.trans (by decide +kernel)
private theorem w109At088Chunk03 : wChunk 1 88 3 = true := (Fast.chunk_eq 1 88 3).symm.trans (by decide +kernel)
private theorem w109At088Chunk04 : wChunk 1 88 4 = true := (Fast.chunk_eq 1 88 4).symm.trans (by decide +kernel)
private theorem w109At088Chunk05 : wChunk 1 88 5 = true := (Fast.chunk_eq 1 88 5).symm.trans (by decide +kernel)
private theorem w109At088Chunk06 : wChunk 1 88 6 = true := (Fast.chunk_eq 1 88 6).symm.trans (by decide +kernel)
private theorem w109At088 : (wTest 1) 88 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 88) = true
  simp only [List.all_cons,List.all_nil,w109At088Chunk00,w109At088Chunk01,w109At088Chunk02,w109At088Chunk03,w109At088Chunk04,w109At088Chunk05,w109At088Chunk06,Bool.and_self]
private theorem w109At089Chunk00 : wChunk 1 89 0 = true := (Fast.chunk_eq 1 89 0).symm.trans (by decide +kernel)
private theorem w109At089Chunk01 : wChunk 1 89 1 = true := (Fast.chunk_eq 1 89 1).symm.trans (by decide +kernel)
private theorem w109At089Chunk02 : wChunk 1 89 2 = true := (Fast.chunk_eq 1 89 2).symm.trans (by decide +kernel)
private theorem w109At089Chunk03 : wChunk 1 89 3 = true := (Fast.chunk_eq 1 89 3).symm.trans (by decide +kernel)
private theorem w109At089Chunk04 : wChunk 1 89 4 = true := (Fast.chunk_eq 1 89 4).symm.trans (by decide +kernel)
private theorem w109At089Chunk05 : wChunk 1 89 5 = true := (Fast.chunk_eq 1 89 5).symm.trans (by decide +kernel)
private theorem w109At089Chunk06 : wChunk 1 89 6 = true := (Fast.chunk_eq 1 89 6).symm.trans (by decide +kernel)
private theorem w109At089 : (wTest 1) 89 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 89) = true
  simp only [List.all_cons,List.all_nil,w109At089Chunk00,w109At089Chunk01,w109At089Chunk02,w109At089Chunk03,w109At089Chunk04,w109At089Chunk05,w109At089Chunk06,Bool.and_self]
theorem w109Pass : w109Ids.all (wTest 1) = true := by
  simp only [w109Ids,List.all_cons,List.all_nil,w109At081,w109At082,w109At083,w109At084,w109At085,w109At086,w109At087,w109At088,w109At089,Bool.and_self]

end Frankl.Certificate.Data
