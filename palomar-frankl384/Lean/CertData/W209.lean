module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w209Ids : List ℕ := [81,82,83,84,85,86,87,88,89]
private theorem w209At081Chunk00 : wChunk 2 81 0 = true := (Fast.chunk_eq 2 81 0).symm.trans (by decide +kernel)
private theorem w209At081Chunk01 : wChunk 2 81 1 = true := (Fast.chunk_eq 2 81 1).symm.trans (by decide +kernel)
private theorem w209At081Chunk02 : wChunk 2 81 2 = true := (Fast.chunk_eq 2 81 2).symm.trans (by decide +kernel)
private theorem w209At081Chunk03 : wChunk 2 81 3 = true := (Fast.chunk_eq 2 81 3).symm.trans (by decide +kernel)
private theorem w209At081Chunk04 : wChunk 2 81 4 = true := (Fast.chunk_eq 2 81 4).symm.trans (by decide +kernel)
private theorem w209At081Chunk05 : wChunk 2 81 5 = true := (Fast.chunk_eq 2 81 5).symm.trans (by decide +kernel)
private theorem w209At081Chunk06 : wChunk 2 81 6 = true := (Fast.chunk_eq 2 81 6).symm.trans (by decide +kernel)
private theorem w209At081Chunk07 : wChunk 2 81 7 = true := (Fast.chunk_eq 2 81 7).symm.trans (by decide +kernel)
private theorem w209At081 : (wTest 2) 81 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 81) = true
  simp only [List.all_cons,List.all_nil,w209At081Chunk00,w209At081Chunk01,w209At081Chunk02,w209At081Chunk03,w209At081Chunk04,w209At081Chunk05,w209At081Chunk06,w209At081Chunk07,Bool.and_self]
private theorem w209At082Chunk00 : wChunk 2 82 0 = true := (Fast.chunk_eq 2 82 0).symm.trans (by decide +kernel)
private theorem w209At082Chunk01 : wChunk 2 82 1 = true := (Fast.chunk_eq 2 82 1).symm.trans (by decide +kernel)
private theorem w209At082Chunk02 : wChunk 2 82 2 = true := (Fast.chunk_eq 2 82 2).symm.trans (by decide +kernel)
private theorem w209At082Chunk03 : wChunk 2 82 3 = true := (Fast.chunk_eq 2 82 3).symm.trans (by decide +kernel)
private theorem w209At082Chunk04 : wChunk 2 82 4 = true := (Fast.chunk_eq 2 82 4).symm.trans (by decide +kernel)
private theorem w209At082Chunk05 : wChunk 2 82 5 = true := (Fast.chunk_eq 2 82 5).symm.trans (by decide +kernel)
private theorem w209At082Chunk06 : wChunk 2 82 6 = true := (Fast.chunk_eq 2 82 6).symm.trans (by decide +kernel)
private theorem w209At082Chunk07 : wChunk 2 82 7 = true := (Fast.chunk_eq 2 82 7).symm.trans (by decide +kernel)
private theorem w209At082 : (wTest 2) 82 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 82) = true
  simp only [List.all_cons,List.all_nil,w209At082Chunk00,w209At082Chunk01,w209At082Chunk02,w209At082Chunk03,w209At082Chunk04,w209At082Chunk05,w209At082Chunk06,w209At082Chunk07,Bool.and_self]
private theorem w209At083Chunk00 : wChunk 2 83 0 = true := (Fast.chunk_eq 2 83 0).symm.trans (by decide +kernel)
private theorem w209At083Chunk01 : wChunk 2 83 1 = true := (Fast.chunk_eq 2 83 1).symm.trans (by decide +kernel)
private theorem w209At083Chunk02 : wChunk 2 83 2 = true := (Fast.chunk_eq 2 83 2).symm.trans (by decide +kernel)
private theorem w209At083Chunk03 : wChunk 2 83 3 = true := (Fast.chunk_eq 2 83 3).symm.trans (by decide +kernel)
private theorem w209At083Chunk04 : wChunk 2 83 4 = true := (Fast.chunk_eq 2 83 4).symm.trans (by decide +kernel)
private theorem w209At083Chunk05 : wChunk 2 83 5 = true := (Fast.chunk_eq 2 83 5).symm.trans (by decide +kernel)
private theorem w209At083Chunk06 : wChunk 2 83 6 = true := (Fast.chunk_eq 2 83 6).symm.trans (by decide +kernel)
private theorem w209At083Chunk07 : wChunk 2 83 7 = true := (Fast.chunk_eq 2 83 7).symm.trans (by decide +kernel)
private theorem w209At083 : (wTest 2) 83 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 83) = true
  simp only [List.all_cons,List.all_nil,w209At083Chunk00,w209At083Chunk01,w209At083Chunk02,w209At083Chunk03,w209At083Chunk04,w209At083Chunk05,w209At083Chunk06,w209At083Chunk07,Bool.and_self]
private theorem w209At084Chunk00 : wChunk 2 84 0 = true := (Fast.chunk_eq 2 84 0).symm.trans (by decide +kernel)
private theorem w209At084Chunk01 : wChunk 2 84 1 = true := (Fast.chunk_eq 2 84 1).symm.trans (by decide +kernel)
private theorem w209At084Chunk02 : wChunk 2 84 2 = true := (Fast.chunk_eq 2 84 2).symm.trans (by decide +kernel)
private theorem w209At084Chunk03 : wChunk 2 84 3 = true := (Fast.chunk_eq 2 84 3).symm.trans (by decide +kernel)
private theorem w209At084Chunk04 : wChunk 2 84 4 = true := (Fast.chunk_eq 2 84 4).symm.trans (by decide +kernel)
private theorem w209At084Chunk05 : wChunk 2 84 5 = true := (Fast.chunk_eq 2 84 5).symm.trans (by decide +kernel)
private theorem w209At084Chunk06 : wChunk 2 84 6 = true := (Fast.chunk_eq 2 84 6).symm.trans (by decide +kernel)
private theorem w209At084Chunk07 : wChunk 2 84 7 = true := (Fast.chunk_eq 2 84 7).symm.trans (by decide +kernel)
private theorem w209At084 : (wTest 2) 84 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 84) = true
  simp only [List.all_cons,List.all_nil,w209At084Chunk00,w209At084Chunk01,w209At084Chunk02,w209At084Chunk03,w209At084Chunk04,w209At084Chunk05,w209At084Chunk06,w209At084Chunk07,Bool.and_self]
private theorem w209At085Chunk00 : wChunk 2 85 0 = true := (Fast.chunk_eq 2 85 0).symm.trans (by decide +kernel)
private theorem w209At085Chunk01 : wChunk 2 85 1 = true := (Fast.chunk_eq 2 85 1).symm.trans (by decide +kernel)
private theorem w209At085Chunk02 : wChunk 2 85 2 = true := (Fast.chunk_eq 2 85 2).symm.trans (by decide +kernel)
private theorem w209At085Chunk03 : wChunk 2 85 3 = true := (Fast.chunk_eq 2 85 3).symm.trans (by decide +kernel)
private theorem w209At085Chunk04 : wChunk 2 85 4 = true := (Fast.chunk_eq 2 85 4).symm.trans (by decide +kernel)
private theorem w209At085Chunk05 : wChunk 2 85 5 = true := (Fast.chunk_eq 2 85 5).symm.trans (by decide +kernel)
private theorem w209At085Chunk06 : wChunk 2 85 6 = true := (Fast.chunk_eq 2 85 6).symm.trans (by decide +kernel)
private theorem w209At085 : (wTest 2) 85 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 85) = true
  simp only [List.all_cons,List.all_nil,w209At085Chunk00,w209At085Chunk01,w209At085Chunk02,w209At085Chunk03,w209At085Chunk04,w209At085Chunk05,w209At085Chunk06,Bool.and_self]
private theorem w209At086Chunk00 : wChunk 2 86 0 = true := (Fast.chunk_eq 2 86 0).symm.trans (by decide +kernel)
private theorem w209At086Chunk01 : wChunk 2 86 1 = true := (Fast.chunk_eq 2 86 1).symm.trans (by decide +kernel)
private theorem w209At086Chunk02 : wChunk 2 86 2 = true := (Fast.chunk_eq 2 86 2).symm.trans (by decide +kernel)
private theorem w209At086Chunk03 : wChunk 2 86 3 = true := (Fast.chunk_eq 2 86 3).symm.trans (by decide +kernel)
private theorem w209At086Chunk04 : wChunk 2 86 4 = true := (Fast.chunk_eq 2 86 4).symm.trans (by decide +kernel)
private theorem w209At086Chunk05 : wChunk 2 86 5 = true := (Fast.chunk_eq 2 86 5).symm.trans (by decide +kernel)
private theorem w209At086Chunk06 : wChunk 2 86 6 = true := (Fast.chunk_eq 2 86 6).symm.trans (by decide +kernel)
private theorem w209At086 : (wTest 2) 86 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 86) = true
  simp only [List.all_cons,List.all_nil,w209At086Chunk00,w209At086Chunk01,w209At086Chunk02,w209At086Chunk03,w209At086Chunk04,w209At086Chunk05,w209At086Chunk06,Bool.and_self]
private theorem w209At087Chunk00 : wChunk 2 87 0 = true := (Fast.chunk_eq 2 87 0).symm.trans (by decide +kernel)
private theorem w209At087Chunk01 : wChunk 2 87 1 = true := (Fast.chunk_eq 2 87 1).symm.trans (by decide +kernel)
private theorem w209At087Chunk02 : wChunk 2 87 2 = true := (Fast.chunk_eq 2 87 2).symm.trans (by decide +kernel)
private theorem w209At087Chunk03 : wChunk 2 87 3 = true := (Fast.chunk_eq 2 87 3).symm.trans (by decide +kernel)
private theorem w209At087Chunk04 : wChunk 2 87 4 = true := (Fast.chunk_eq 2 87 4).symm.trans (by decide +kernel)
private theorem w209At087Chunk05 : wChunk 2 87 5 = true := (Fast.chunk_eq 2 87 5).symm.trans (by decide +kernel)
private theorem w209At087Chunk06 : wChunk 2 87 6 = true := (Fast.chunk_eq 2 87 6).symm.trans (by decide +kernel)
private theorem w209At087 : (wTest 2) 87 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 87) = true
  simp only [List.all_cons,List.all_nil,w209At087Chunk00,w209At087Chunk01,w209At087Chunk02,w209At087Chunk03,w209At087Chunk04,w209At087Chunk05,w209At087Chunk06,Bool.and_self]
private theorem w209At088Chunk00 : wChunk 2 88 0 = true := (Fast.chunk_eq 2 88 0).symm.trans (by decide +kernel)
private theorem w209At088Chunk01 : wChunk 2 88 1 = true := (Fast.chunk_eq 2 88 1).symm.trans (by decide +kernel)
private theorem w209At088Chunk02 : wChunk 2 88 2 = true := (Fast.chunk_eq 2 88 2).symm.trans (by decide +kernel)
private theorem w209At088Chunk03 : wChunk 2 88 3 = true := (Fast.chunk_eq 2 88 3).symm.trans (by decide +kernel)
private theorem w209At088Chunk04 : wChunk 2 88 4 = true := (Fast.chunk_eq 2 88 4).symm.trans (by decide +kernel)
private theorem w209At088Chunk05 : wChunk 2 88 5 = true := (Fast.chunk_eq 2 88 5).symm.trans (by decide +kernel)
private theorem w209At088Chunk06 : wChunk 2 88 6 = true := (Fast.chunk_eq 2 88 6).symm.trans (by decide +kernel)
private theorem w209At088 : (wTest 2) 88 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 88) = true
  simp only [List.all_cons,List.all_nil,w209At088Chunk00,w209At088Chunk01,w209At088Chunk02,w209At088Chunk03,w209At088Chunk04,w209At088Chunk05,w209At088Chunk06,Bool.and_self]
private theorem w209At089Chunk00 : wChunk 2 89 0 = true := (Fast.chunk_eq 2 89 0).symm.trans (by decide +kernel)
private theorem w209At089Chunk01 : wChunk 2 89 1 = true := (Fast.chunk_eq 2 89 1).symm.trans (by decide +kernel)
private theorem w209At089Chunk02 : wChunk 2 89 2 = true := (Fast.chunk_eq 2 89 2).symm.trans (by decide +kernel)
private theorem w209At089Chunk03 : wChunk 2 89 3 = true := (Fast.chunk_eq 2 89 3).symm.trans (by decide +kernel)
private theorem w209At089Chunk04 : wChunk 2 89 4 = true := (Fast.chunk_eq 2 89 4).symm.trans (by decide +kernel)
private theorem w209At089Chunk05 : wChunk 2 89 5 = true := (Fast.chunk_eq 2 89 5).symm.trans (by decide +kernel)
private theorem w209At089Chunk06 : wChunk 2 89 6 = true := (Fast.chunk_eq 2 89 6).symm.trans (by decide +kernel)
private theorem w209At089 : (wTest 2) 89 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 89) = true
  simp only [List.all_cons,List.all_nil,w209At089Chunk00,w209At089Chunk01,w209At089Chunk02,w209At089Chunk03,w209At089Chunk04,w209At089Chunk05,w209At089Chunk06,Bool.and_self]
theorem w209Pass : w209Ids.all (wTest 2) = true := by
  simp only [w209Ids,List.all_cons,List.all_nil,w209At081,w209At082,w209At083,w209At084,w209At085,w209At086,w209At087,w209At088,w209At089,Bool.and_self]

end Frankl.Certificate.Data
