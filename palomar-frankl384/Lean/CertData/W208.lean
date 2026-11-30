module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w208Ids : List ℕ := [72,73,74,75,76,77,78,79,80]
private theorem w208At072Chunk00 : wChunk 2 72 0 = true := (Fast.chunk_eq 2 72 0).symm.trans (by decide +kernel)
private theorem w208At072Chunk01 : wChunk 2 72 1 = true := (Fast.chunk_eq 2 72 1).symm.trans (by decide +kernel)
private theorem w208At072Chunk02 : wChunk 2 72 2 = true := (Fast.chunk_eq 2 72 2).symm.trans (by decide +kernel)
private theorem w208At072Chunk03 : wChunk 2 72 3 = true := (Fast.chunk_eq 2 72 3).symm.trans (by decide +kernel)
private theorem w208At072Chunk04 : wChunk 2 72 4 = true := (Fast.chunk_eq 2 72 4).symm.trans (by decide +kernel)
private theorem w208At072Chunk05 : wChunk 2 72 5 = true := (Fast.chunk_eq 2 72 5).symm.trans (by decide +kernel)
private theorem w208At072Chunk06 : wChunk 2 72 6 = true := (Fast.chunk_eq 2 72 6).symm.trans (by decide +kernel)
private theorem w208At072Chunk07 : wChunk 2 72 7 = true := (Fast.chunk_eq 2 72 7).symm.trans (by decide +kernel)
private theorem w208At072Chunk08 : wChunk 2 72 8 = true := (Fast.chunk_eq 2 72 8).symm.trans (by decide +kernel)
private theorem w208At072 : (wTest 2) 72 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 72) = true
  simp only [List.all_cons,List.all_nil,w208At072Chunk00,w208At072Chunk01,w208At072Chunk02,w208At072Chunk03,w208At072Chunk04,w208At072Chunk05,w208At072Chunk06,w208At072Chunk07,w208At072Chunk08,Bool.and_self]
private theorem w208At073Chunk00 : wChunk 2 73 0 = true := (Fast.chunk_eq 2 73 0).symm.trans (by decide +kernel)
private theorem w208At073Chunk01 : wChunk 2 73 1 = true := (Fast.chunk_eq 2 73 1).symm.trans (by decide +kernel)
private theorem w208At073Chunk02 : wChunk 2 73 2 = true := (Fast.chunk_eq 2 73 2).symm.trans (by decide +kernel)
private theorem w208At073Chunk03 : wChunk 2 73 3 = true := (Fast.chunk_eq 2 73 3).symm.trans (by decide +kernel)
private theorem w208At073Chunk04 : wChunk 2 73 4 = true := (Fast.chunk_eq 2 73 4).symm.trans (by decide +kernel)
private theorem w208At073Chunk05 : wChunk 2 73 5 = true := (Fast.chunk_eq 2 73 5).symm.trans (by decide +kernel)
private theorem w208At073Chunk06 : wChunk 2 73 6 = true := (Fast.chunk_eq 2 73 6).symm.trans (by decide +kernel)
private theorem w208At073Chunk07 : wChunk 2 73 7 = true := (Fast.chunk_eq 2 73 7).symm.trans (by decide +kernel)
private theorem w208At073Chunk08 : wChunk 2 73 8 = true := (Fast.chunk_eq 2 73 8).symm.trans (by decide +kernel)
private theorem w208At073 : (wTest 2) 73 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 73) = true
  simp only [List.all_cons,List.all_nil,w208At073Chunk00,w208At073Chunk01,w208At073Chunk02,w208At073Chunk03,w208At073Chunk04,w208At073Chunk05,w208At073Chunk06,w208At073Chunk07,w208At073Chunk08,Bool.and_self]
private theorem w208At074Chunk00 : wChunk 2 74 0 = true := (Fast.chunk_eq 2 74 0).symm.trans (by decide +kernel)
private theorem w208At074Chunk01 : wChunk 2 74 1 = true := (Fast.chunk_eq 2 74 1).symm.trans (by decide +kernel)
private theorem w208At074Chunk02 : wChunk 2 74 2 = true := (Fast.chunk_eq 2 74 2).symm.trans (by decide +kernel)
private theorem w208At074Chunk03 : wChunk 2 74 3 = true := (Fast.chunk_eq 2 74 3).symm.trans (by decide +kernel)
private theorem w208At074Chunk04 : wChunk 2 74 4 = true := (Fast.chunk_eq 2 74 4).symm.trans (by decide +kernel)
private theorem w208At074Chunk05 : wChunk 2 74 5 = true := (Fast.chunk_eq 2 74 5).symm.trans (by decide +kernel)
private theorem w208At074Chunk06 : wChunk 2 74 6 = true := (Fast.chunk_eq 2 74 6).symm.trans (by decide +kernel)
private theorem w208At074Chunk07 : wChunk 2 74 7 = true := (Fast.chunk_eq 2 74 7).symm.trans (by decide +kernel)
private theorem w208At074Chunk08 : wChunk 2 74 8 = true := (Fast.chunk_eq 2 74 8).symm.trans (by decide +kernel)
private theorem w208At074 : (wTest 2) 74 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 74) = true
  simp only [List.all_cons,List.all_nil,w208At074Chunk00,w208At074Chunk01,w208At074Chunk02,w208At074Chunk03,w208At074Chunk04,w208At074Chunk05,w208At074Chunk06,w208At074Chunk07,w208At074Chunk08,Bool.and_self]
private theorem w208At075Chunk00 : wChunk 2 75 0 = true := (Fast.chunk_eq 2 75 0).symm.trans (by decide +kernel)
private theorem w208At075Chunk01 : wChunk 2 75 1 = true := (Fast.chunk_eq 2 75 1).symm.trans (by decide +kernel)
private theorem w208At075Chunk02 : wChunk 2 75 2 = true := (Fast.chunk_eq 2 75 2).symm.trans (by decide +kernel)
private theorem w208At075Chunk03 : wChunk 2 75 3 = true := (Fast.chunk_eq 2 75 3).symm.trans (by decide +kernel)
private theorem w208At075Chunk04 : wChunk 2 75 4 = true := (Fast.chunk_eq 2 75 4).symm.trans (by decide +kernel)
private theorem w208At075Chunk05 : wChunk 2 75 5 = true := (Fast.chunk_eq 2 75 5).symm.trans (by decide +kernel)
private theorem w208At075Chunk06 : wChunk 2 75 6 = true := (Fast.chunk_eq 2 75 6).symm.trans (by decide +kernel)
private theorem w208At075Chunk07 : wChunk 2 75 7 = true := (Fast.chunk_eq 2 75 7).symm.trans (by decide +kernel)
private theorem w208At075Chunk08 : wChunk 2 75 8 = true := (Fast.chunk_eq 2 75 8).symm.trans (by decide +kernel)
private theorem w208At075 : (wTest 2) 75 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 75) = true
  simp only [List.all_cons,List.all_nil,w208At075Chunk00,w208At075Chunk01,w208At075Chunk02,w208At075Chunk03,w208At075Chunk04,w208At075Chunk05,w208At075Chunk06,w208At075Chunk07,w208At075Chunk08,Bool.and_self]
private theorem w208At076Chunk00 : wChunk 2 76 0 = true := (Fast.chunk_eq 2 76 0).symm.trans (by decide +kernel)
private theorem w208At076Chunk01 : wChunk 2 76 1 = true := (Fast.chunk_eq 2 76 1).symm.trans (by decide +kernel)
private theorem w208At076Chunk02 : wChunk 2 76 2 = true := (Fast.chunk_eq 2 76 2).symm.trans (by decide +kernel)
private theorem w208At076Chunk03 : wChunk 2 76 3 = true := (Fast.chunk_eq 2 76 3).symm.trans (by decide +kernel)
private theorem w208At076Chunk04 : wChunk 2 76 4 = true := (Fast.chunk_eq 2 76 4).symm.trans (by decide +kernel)
private theorem w208At076Chunk05 : wChunk 2 76 5 = true := (Fast.chunk_eq 2 76 5).symm.trans (by decide +kernel)
private theorem w208At076Chunk06 : wChunk 2 76 6 = true := (Fast.chunk_eq 2 76 6).symm.trans (by decide +kernel)
private theorem w208At076Chunk07 : wChunk 2 76 7 = true := (Fast.chunk_eq 2 76 7).symm.trans (by decide +kernel)
private theorem w208At076Chunk08 : wChunk 2 76 8 = true := (Fast.chunk_eq 2 76 8).symm.trans (by decide +kernel)
private theorem w208At076 : (wTest 2) 76 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 76) = true
  simp only [List.all_cons,List.all_nil,w208At076Chunk00,w208At076Chunk01,w208At076Chunk02,w208At076Chunk03,w208At076Chunk04,w208At076Chunk05,w208At076Chunk06,w208At076Chunk07,w208At076Chunk08,Bool.and_self]
private theorem w208At077Chunk00 : wChunk 2 77 0 = true := (Fast.chunk_eq 2 77 0).symm.trans (by decide +kernel)
private theorem w208At077Chunk01 : wChunk 2 77 1 = true := (Fast.chunk_eq 2 77 1).symm.trans (by decide +kernel)
private theorem w208At077Chunk02 : wChunk 2 77 2 = true := (Fast.chunk_eq 2 77 2).symm.trans (by decide +kernel)
private theorem w208At077Chunk03 : wChunk 2 77 3 = true := (Fast.chunk_eq 2 77 3).symm.trans (by decide +kernel)
private theorem w208At077Chunk04 : wChunk 2 77 4 = true := (Fast.chunk_eq 2 77 4).symm.trans (by decide +kernel)
private theorem w208At077Chunk05 : wChunk 2 77 5 = true := (Fast.chunk_eq 2 77 5).symm.trans (by decide +kernel)
private theorem w208At077Chunk06 : wChunk 2 77 6 = true := (Fast.chunk_eq 2 77 6).symm.trans (by decide +kernel)
private theorem w208At077Chunk07 : wChunk 2 77 7 = true := (Fast.chunk_eq 2 77 7).symm.trans (by decide +kernel)
private theorem w208At077 : (wTest 2) 77 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 77) = true
  simp only [List.all_cons,List.all_nil,w208At077Chunk00,w208At077Chunk01,w208At077Chunk02,w208At077Chunk03,w208At077Chunk04,w208At077Chunk05,w208At077Chunk06,w208At077Chunk07,Bool.and_self]
private theorem w208At078Chunk00 : wChunk 2 78 0 = true := (Fast.chunk_eq 2 78 0).symm.trans (by decide +kernel)
private theorem w208At078Chunk01 : wChunk 2 78 1 = true := (Fast.chunk_eq 2 78 1).symm.trans (by decide +kernel)
private theorem w208At078Chunk02 : wChunk 2 78 2 = true := (Fast.chunk_eq 2 78 2).symm.trans (by decide +kernel)
private theorem w208At078Chunk03 : wChunk 2 78 3 = true := (Fast.chunk_eq 2 78 3).symm.trans (by decide +kernel)
private theorem w208At078Chunk04 : wChunk 2 78 4 = true := (Fast.chunk_eq 2 78 4).symm.trans (by decide +kernel)
private theorem w208At078Chunk05 : wChunk 2 78 5 = true := (Fast.chunk_eq 2 78 5).symm.trans (by decide +kernel)
private theorem w208At078Chunk06 : wChunk 2 78 6 = true := (Fast.chunk_eq 2 78 6).symm.trans (by decide +kernel)
private theorem w208At078Chunk07 : wChunk 2 78 7 = true := (Fast.chunk_eq 2 78 7).symm.trans (by decide +kernel)
private theorem w208At078 : (wTest 2) 78 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 78) = true
  simp only [List.all_cons,List.all_nil,w208At078Chunk00,w208At078Chunk01,w208At078Chunk02,w208At078Chunk03,w208At078Chunk04,w208At078Chunk05,w208At078Chunk06,w208At078Chunk07,Bool.and_self]
private theorem w208At079Chunk00 : wChunk 2 79 0 = true := (Fast.chunk_eq 2 79 0).symm.trans (by decide +kernel)
private theorem w208At079Chunk01 : wChunk 2 79 1 = true := (Fast.chunk_eq 2 79 1).symm.trans (by decide +kernel)
private theorem w208At079Chunk02 : wChunk 2 79 2 = true := (Fast.chunk_eq 2 79 2).symm.trans (by decide +kernel)
private theorem w208At079Chunk03 : wChunk 2 79 3 = true := (Fast.chunk_eq 2 79 3).symm.trans (by decide +kernel)
private theorem w208At079Chunk04 : wChunk 2 79 4 = true := (Fast.chunk_eq 2 79 4).symm.trans (by decide +kernel)
private theorem w208At079Chunk05 : wChunk 2 79 5 = true := (Fast.chunk_eq 2 79 5).symm.trans (by decide +kernel)
private theorem w208At079Chunk06 : wChunk 2 79 6 = true := (Fast.chunk_eq 2 79 6).symm.trans (by decide +kernel)
private theorem w208At079Chunk07 : wChunk 2 79 7 = true := (Fast.chunk_eq 2 79 7).symm.trans (by decide +kernel)
private theorem w208At079 : (wTest 2) 79 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 79) = true
  simp only [List.all_cons,List.all_nil,w208At079Chunk00,w208At079Chunk01,w208At079Chunk02,w208At079Chunk03,w208At079Chunk04,w208At079Chunk05,w208At079Chunk06,w208At079Chunk07,Bool.and_self]
private theorem w208At080Chunk00 : wChunk 2 80 0 = true := (Fast.chunk_eq 2 80 0).symm.trans (by decide +kernel)
private theorem w208At080Chunk01 : wChunk 2 80 1 = true := (Fast.chunk_eq 2 80 1).symm.trans (by decide +kernel)
private theorem w208At080Chunk02 : wChunk 2 80 2 = true := (Fast.chunk_eq 2 80 2).symm.trans (by decide +kernel)
private theorem w208At080Chunk03 : wChunk 2 80 3 = true := (Fast.chunk_eq 2 80 3).symm.trans (by decide +kernel)
private theorem w208At080Chunk04 : wChunk 2 80 4 = true := (Fast.chunk_eq 2 80 4).symm.trans (by decide +kernel)
private theorem w208At080Chunk05 : wChunk 2 80 5 = true := (Fast.chunk_eq 2 80 5).symm.trans (by decide +kernel)
private theorem w208At080Chunk06 : wChunk 2 80 6 = true := (Fast.chunk_eq 2 80 6).symm.trans (by decide +kernel)
private theorem w208At080Chunk07 : wChunk 2 80 7 = true := (Fast.chunk_eq 2 80 7).symm.trans (by decide +kernel)
private theorem w208At080 : (wTest 2) 80 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 2 80) = true
  simp only [List.all_cons,List.all_nil,w208At080Chunk00,w208At080Chunk01,w208At080Chunk02,w208At080Chunk03,w208At080Chunk04,w208At080Chunk05,w208At080Chunk06,w208At080Chunk07,Bool.and_self]
theorem w208Pass : w208Ids.all (wTest 2) = true := by
  simp only [w208Ids,List.all_cons,List.all_nil,w208At072,w208At073,w208At074,w208At075,w208At076,w208At077,w208At078,w208At079,w208At080,Bool.and_self]

end Frankl.Certificate.Data
