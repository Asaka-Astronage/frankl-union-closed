module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w008Ids : List ℕ := [72,73,74,75,76,77,78,79,80]
private theorem w008At072Chunk00 : wChunk 0 72 0 = true := (Fast.chunk_eq 0 72 0).symm.trans (by decide +kernel)
private theorem w008At072Chunk01 : wChunk 0 72 1 = true := (Fast.chunk_eq 0 72 1).symm.trans (by decide +kernel)
private theorem w008At072Chunk02 : wChunk 0 72 2 = true := (Fast.chunk_eq 0 72 2).symm.trans (by decide +kernel)
private theorem w008At072Chunk03 : wChunk 0 72 3 = true := (Fast.chunk_eq 0 72 3).symm.trans (by decide +kernel)
private theorem w008At072Chunk04 : wChunk 0 72 4 = true := (Fast.chunk_eq 0 72 4).symm.trans (by decide +kernel)
private theorem w008At072Chunk05 : wChunk 0 72 5 = true := (Fast.chunk_eq 0 72 5).symm.trans (by decide +kernel)
private theorem w008At072Chunk06 : wChunk 0 72 6 = true := (Fast.chunk_eq 0 72 6).symm.trans (by decide +kernel)
private theorem w008At072Chunk07 : wChunk 0 72 7 = true := (Fast.chunk_eq 0 72 7).symm.trans (by decide +kernel)
private theorem w008At072Chunk08 : wChunk 0 72 8 = true := (Fast.chunk_eq 0 72 8).symm.trans (by decide +kernel)
private theorem w008At072 : (wTest 0) 72 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 72) = true
  simp only [List.all_cons,List.all_nil,w008At072Chunk00,w008At072Chunk01,w008At072Chunk02,w008At072Chunk03,w008At072Chunk04,w008At072Chunk05,w008At072Chunk06,w008At072Chunk07,w008At072Chunk08,Bool.and_self]
private theorem w008At073Chunk00 : wChunk 0 73 0 = true := (Fast.chunk_eq 0 73 0).symm.trans (by decide +kernel)
private theorem w008At073Chunk01 : wChunk 0 73 1 = true := (Fast.chunk_eq 0 73 1).symm.trans (by decide +kernel)
private theorem w008At073Chunk02 : wChunk 0 73 2 = true := (Fast.chunk_eq 0 73 2).symm.trans (by decide +kernel)
private theorem w008At073Chunk03 : wChunk 0 73 3 = true := (Fast.chunk_eq 0 73 3).symm.trans (by decide +kernel)
private theorem w008At073Chunk04 : wChunk 0 73 4 = true := (Fast.chunk_eq 0 73 4).symm.trans (by decide +kernel)
private theorem w008At073Chunk05 : wChunk 0 73 5 = true := (Fast.chunk_eq 0 73 5).symm.trans (by decide +kernel)
private theorem w008At073Chunk06 : wChunk 0 73 6 = true := (Fast.chunk_eq 0 73 6).symm.trans (by decide +kernel)
private theorem w008At073Chunk07 : wChunk 0 73 7 = true := (Fast.chunk_eq 0 73 7).symm.trans (by decide +kernel)
private theorem w008At073Chunk08 : wChunk 0 73 8 = true := (Fast.chunk_eq 0 73 8).symm.trans (by decide +kernel)
private theorem w008At073 : (wTest 0) 73 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 73) = true
  simp only [List.all_cons,List.all_nil,w008At073Chunk00,w008At073Chunk01,w008At073Chunk02,w008At073Chunk03,w008At073Chunk04,w008At073Chunk05,w008At073Chunk06,w008At073Chunk07,w008At073Chunk08,Bool.and_self]
private theorem w008At074Chunk00 : wChunk 0 74 0 = true := (Fast.chunk_eq 0 74 0).symm.trans (by decide +kernel)
private theorem w008At074Chunk01 : wChunk 0 74 1 = true := (Fast.chunk_eq 0 74 1).symm.trans (by decide +kernel)
private theorem w008At074Chunk02 : wChunk 0 74 2 = true := (Fast.chunk_eq 0 74 2).symm.trans (by decide +kernel)
private theorem w008At074Chunk03 : wChunk 0 74 3 = true := (Fast.chunk_eq 0 74 3).symm.trans (by decide +kernel)
private theorem w008At074Chunk04 : wChunk 0 74 4 = true := (Fast.chunk_eq 0 74 4).symm.trans (by decide +kernel)
private theorem w008At074Chunk05 : wChunk 0 74 5 = true := (Fast.chunk_eq 0 74 5).symm.trans (by decide +kernel)
private theorem w008At074Chunk06 : wChunk 0 74 6 = true := (Fast.chunk_eq 0 74 6).symm.trans (by decide +kernel)
private theorem w008At074Chunk07 : wChunk 0 74 7 = true := (Fast.chunk_eq 0 74 7).symm.trans (by decide +kernel)
private theorem w008At074Chunk08 : wChunk 0 74 8 = true := (Fast.chunk_eq 0 74 8).symm.trans (by decide +kernel)
private theorem w008At074 : (wTest 0) 74 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 74) = true
  simp only [List.all_cons,List.all_nil,w008At074Chunk00,w008At074Chunk01,w008At074Chunk02,w008At074Chunk03,w008At074Chunk04,w008At074Chunk05,w008At074Chunk06,w008At074Chunk07,w008At074Chunk08,Bool.and_self]
private theorem w008At075Chunk00 : wChunk 0 75 0 = true := (Fast.chunk_eq 0 75 0).symm.trans (by decide +kernel)
private theorem w008At075Chunk01 : wChunk 0 75 1 = true := (Fast.chunk_eq 0 75 1).symm.trans (by decide +kernel)
private theorem w008At075Chunk02 : wChunk 0 75 2 = true := (Fast.chunk_eq 0 75 2).symm.trans (by decide +kernel)
private theorem w008At075Chunk03 : wChunk 0 75 3 = true := (Fast.chunk_eq 0 75 3).symm.trans (by decide +kernel)
private theorem w008At075Chunk04 : wChunk 0 75 4 = true := (Fast.chunk_eq 0 75 4).symm.trans (by decide +kernel)
private theorem w008At075Chunk05 : wChunk 0 75 5 = true := (Fast.chunk_eq 0 75 5).symm.trans (by decide +kernel)
private theorem w008At075Chunk06 : wChunk 0 75 6 = true := (Fast.chunk_eq 0 75 6).symm.trans (by decide +kernel)
private theorem w008At075Chunk07 : wChunk 0 75 7 = true := (Fast.chunk_eq 0 75 7).symm.trans (by decide +kernel)
private theorem w008At075Chunk08 : wChunk 0 75 8 = true := (Fast.chunk_eq 0 75 8).symm.trans (by decide +kernel)
private theorem w008At075 : (wTest 0) 75 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 75) = true
  simp only [List.all_cons,List.all_nil,w008At075Chunk00,w008At075Chunk01,w008At075Chunk02,w008At075Chunk03,w008At075Chunk04,w008At075Chunk05,w008At075Chunk06,w008At075Chunk07,w008At075Chunk08,Bool.and_self]
private theorem w008At076Chunk00 : wChunk 0 76 0 = true := (Fast.chunk_eq 0 76 0).symm.trans (by decide +kernel)
private theorem w008At076Chunk01 : wChunk 0 76 1 = true := (Fast.chunk_eq 0 76 1).symm.trans (by decide +kernel)
private theorem w008At076Chunk02 : wChunk 0 76 2 = true := (Fast.chunk_eq 0 76 2).symm.trans (by decide +kernel)
private theorem w008At076Chunk03 : wChunk 0 76 3 = true := (Fast.chunk_eq 0 76 3).symm.trans (by decide +kernel)
private theorem w008At076Chunk04 : wChunk 0 76 4 = true := (Fast.chunk_eq 0 76 4).symm.trans (by decide +kernel)
private theorem w008At076Chunk05 : wChunk 0 76 5 = true := (Fast.chunk_eq 0 76 5).symm.trans (by decide +kernel)
private theorem w008At076Chunk06 : wChunk 0 76 6 = true := (Fast.chunk_eq 0 76 6).symm.trans (by decide +kernel)
private theorem w008At076Chunk07 : wChunk 0 76 7 = true := (Fast.chunk_eq 0 76 7).symm.trans (by decide +kernel)
private theorem w008At076Chunk08 : wChunk 0 76 8 = true := (Fast.chunk_eq 0 76 8).symm.trans (by decide +kernel)
private theorem w008At076 : (wTest 0) 76 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 76) = true
  simp only [List.all_cons,List.all_nil,w008At076Chunk00,w008At076Chunk01,w008At076Chunk02,w008At076Chunk03,w008At076Chunk04,w008At076Chunk05,w008At076Chunk06,w008At076Chunk07,w008At076Chunk08,Bool.and_self]
private theorem w008At077Chunk00 : wChunk 0 77 0 = true := (Fast.chunk_eq 0 77 0).symm.trans (by decide +kernel)
private theorem w008At077Chunk01 : wChunk 0 77 1 = true := (Fast.chunk_eq 0 77 1).symm.trans (by decide +kernel)
private theorem w008At077Chunk02 : wChunk 0 77 2 = true := (Fast.chunk_eq 0 77 2).symm.trans (by decide +kernel)
private theorem w008At077Chunk03 : wChunk 0 77 3 = true := (Fast.chunk_eq 0 77 3).symm.trans (by decide +kernel)
private theorem w008At077Chunk04 : wChunk 0 77 4 = true := (Fast.chunk_eq 0 77 4).symm.trans (by decide +kernel)
private theorem w008At077Chunk05 : wChunk 0 77 5 = true := (Fast.chunk_eq 0 77 5).symm.trans (by decide +kernel)
private theorem w008At077Chunk06 : wChunk 0 77 6 = true := (Fast.chunk_eq 0 77 6).symm.trans (by decide +kernel)
private theorem w008At077Chunk07 : wChunk 0 77 7 = true := (Fast.chunk_eq 0 77 7).symm.trans (by decide +kernel)
private theorem w008At077 : (wTest 0) 77 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 77) = true
  simp only [List.all_cons,List.all_nil,w008At077Chunk00,w008At077Chunk01,w008At077Chunk02,w008At077Chunk03,w008At077Chunk04,w008At077Chunk05,w008At077Chunk06,w008At077Chunk07,Bool.and_self]
private theorem w008At078Chunk00 : wChunk 0 78 0 = true := (Fast.chunk_eq 0 78 0).symm.trans (by decide +kernel)
private theorem w008At078Chunk01 : wChunk 0 78 1 = true := (Fast.chunk_eq 0 78 1).symm.trans (by decide +kernel)
private theorem w008At078Chunk02 : wChunk 0 78 2 = true := (Fast.chunk_eq 0 78 2).symm.trans (by decide +kernel)
private theorem w008At078Chunk03 : wChunk 0 78 3 = true := (Fast.chunk_eq 0 78 3).symm.trans (by decide +kernel)
private theorem w008At078Chunk04 : wChunk 0 78 4 = true := (Fast.chunk_eq 0 78 4).symm.trans (by decide +kernel)
private theorem w008At078Chunk05 : wChunk 0 78 5 = true := (Fast.chunk_eq 0 78 5).symm.trans (by decide +kernel)
private theorem w008At078Chunk06 : wChunk 0 78 6 = true := (Fast.chunk_eq 0 78 6).symm.trans (by decide +kernel)
private theorem w008At078Chunk07 : wChunk 0 78 7 = true := (Fast.chunk_eq 0 78 7).symm.trans (by decide +kernel)
private theorem w008At078 : (wTest 0) 78 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 78) = true
  simp only [List.all_cons,List.all_nil,w008At078Chunk00,w008At078Chunk01,w008At078Chunk02,w008At078Chunk03,w008At078Chunk04,w008At078Chunk05,w008At078Chunk06,w008At078Chunk07,Bool.and_self]
private theorem w008At079Chunk00 : wChunk 0 79 0 = true := (Fast.chunk_eq 0 79 0).symm.trans (by decide +kernel)
private theorem w008At079Chunk01 : wChunk 0 79 1 = true := (Fast.chunk_eq 0 79 1).symm.trans (by decide +kernel)
private theorem w008At079Chunk02 : wChunk 0 79 2 = true := (Fast.chunk_eq 0 79 2).symm.trans (by decide +kernel)
private theorem w008At079Chunk03 : wChunk 0 79 3 = true := (Fast.chunk_eq 0 79 3).symm.trans (by decide +kernel)
private theorem w008At079Chunk04 : wChunk 0 79 4 = true := (Fast.chunk_eq 0 79 4).symm.trans (by decide +kernel)
private theorem w008At079Chunk05 : wChunk 0 79 5 = true := (Fast.chunk_eq 0 79 5).symm.trans (by decide +kernel)
private theorem w008At079Chunk06 : wChunk 0 79 6 = true := (Fast.chunk_eq 0 79 6).symm.trans (by decide +kernel)
private theorem w008At079Chunk07 : wChunk 0 79 7 = true := (Fast.chunk_eq 0 79 7).symm.trans (by decide +kernel)
private theorem w008At079 : (wTest 0) 79 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 79) = true
  simp only [List.all_cons,List.all_nil,w008At079Chunk00,w008At079Chunk01,w008At079Chunk02,w008At079Chunk03,w008At079Chunk04,w008At079Chunk05,w008At079Chunk06,w008At079Chunk07,Bool.and_self]
private theorem w008At080Chunk00 : wChunk 0 80 0 = true := (Fast.chunk_eq 0 80 0).symm.trans (by decide +kernel)
private theorem w008At080Chunk01 : wChunk 0 80 1 = true := (Fast.chunk_eq 0 80 1).symm.trans (by decide +kernel)
private theorem w008At080Chunk02 : wChunk 0 80 2 = true := (Fast.chunk_eq 0 80 2).symm.trans (by decide +kernel)
private theorem w008At080Chunk03 : wChunk 0 80 3 = true := (Fast.chunk_eq 0 80 3).symm.trans (by decide +kernel)
private theorem w008At080Chunk04 : wChunk 0 80 4 = true := (Fast.chunk_eq 0 80 4).symm.trans (by decide +kernel)
private theorem w008At080Chunk05 : wChunk 0 80 5 = true := (Fast.chunk_eq 0 80 5).symm.trans (by decide +kernel)
private theorem w008At080Chunk06 : wChunk 0 80 6 = true := (Fast.chunk_eq 0 80 6).symm.trans (by decide +kernel)
private theorem w008At080Chunk07 : wChunk 0 80 7 = true := (Fast.chunk_eq 0 80 7).symm.trans (by decide +kernel)
private theorem w008At080 : (wTest 0) 80 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 0 80) = true
  simp only [List.all_cons,List.all_nil,w008At080Chunk00,w008At080Chunk01,w008At080Chunk02,w008At080Chunk03,w008At080Chunk04,w008At080Chunk05,w008At080Chunk06,w008At080Chunk07,Bool.and_self]
theorem w008Pass : w008Ids.all (wTest 0) = true := by
  simp only [w008Ids,List.all_cons,List.all_nil,w008At072,w008At073,w008At074,w008At075,w008At076,w008At077,w008At078,w008At079,w008At080,Bool.and_self]

end Frankl.Certificate.Data
