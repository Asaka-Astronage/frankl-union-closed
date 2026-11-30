module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w108Ids : List ℕ := [72,73,74,75,76,77,78,79,80]
private theorem w108At072Chunk00 : wChunk 1 72 0 = true := (Fast.chunk_eq 1 72 0).symm.trans (by decide +kernel)
private theorem w108At072Chunk01 : wChunk 1 72 1 = true := (Fast.chunk_eq 1 72 1).symm.trans (by decide +kernel)
private theorem w108At072Chunk02 : wChunk 1 72 2 = true := (Fast.chunk_eq 1 72 2).symm.trans (by decide +kernel)
private theorem w108At072Chunk03 : wChunk 1 72 3 = true := (Fast.chunk_eq 1 72 3).symm.trans (by decide +kernel)
private theorem w108At072Chunk04 : wChunk 1 72 4 = true := (Fast.chunk_eq 1 72 4).symm.trans (by decide +kernel)
private theorem w108At072Chunk05 : wChunk 1 72 5 = true := (Fast.chunk_eq 1 72 5).symm.trans (by decide +kernel)
private theorem w108At072Chunk06 : wChunk 1 72 6 = true := (Fast.chunk_eq 1 72 6).symm.trans (by decide +kernel)
private theorem w108At072Chunk07 : wChunk 1 72 7 = true := (Fast.chunk_eq 1 72 7).symm.trans (by decide +kernel)
private theorem w108At072Chunk08 : wChunk 1 72 8 = true := (Fast.chunk_eq 1 72 8).symm.trans (by decide +kernel)
private theorem w108At072 : (wTest 1) 72 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 72) = true
  simp only [List.all_cons,List.all_nil,w108At072Chunk00,w108At072Chunk01,w108At072Chunk02,w108At072Chunk03,w108At072Chunk04,w108At072Chunk05,w108At072Chunk06,w108At072Chunk07,w108At072Chunk08,Bool.and_self]
private theorem w108At073Chunk00 : wChunk 1 73 0 = true := (Fast.chunk_eq 1 73 0).symm.trans (by decide +kernel)
private theorem w108At073Chunk01 : wChunk 1 73 1 = true := (Fast.chunk_eq 1 73 1).symm.trans (by decide +kernel)
private theorem w108At073Chunk02 : wChunk 1 73 2 = true := (Fast.chunk_eq 1 73 2).symm.trans (by decide +kernel)
private theorem w108At073Chunk03 : wChunk 1 73 3 = true := (Fast.chunk_eq 1 73 3).symm.trans (by decide +kernel)
private theorem w108At073Chunk04 : wChunk 1 73 4 = true := (Fast.chunk_eq 1 73 4).symm.trans (by decide +kernel)
private theorem w108At073Chunk05 : wChunk 1 73 5 = true := (Fast.chunk_eq 1 73 5).symm.trans (by decide +kernel)
private theorem w108At073Chunk06 : wChunk 1 73 6 = true := (Fast.chunk_eq 1 73 6).symm.trans (by decide +kernel)
private theorem w108At073Chunk07 : wChunk 1 73 7 = true := (Fast.chunk_eq 1 73 7).symm.trans (by decide +kernel)
private theorem w108At073Chunk08 : wChunk 1 73 8 = true := (Fast.chunk_eq 1 73 8).symm.trans (by decide +kernel)
private theorem w108At073 : (wTest 1) 73 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 73) = true
  simp only [List.all_cons,List.all_nil,w108At073Chunk00,w108At073Chunk01,w108At073Chunk02,w108At073Chunk03,w108At073Chunk04,w108At073Chunk05,w108At073Chunk06,w108At073Chunk07,w108At073Chunk08,Bool.and_self]
private theorem w108At074Chunk00 : wChunk 1 74 0 = true := (Fast.chunk_eq 1 74 0).symm.trans (by decide +kernel)
private theorem w108At074Chunk01 : wChunk 1 74 1 = true := (Fast.chunk_eq 1 74 1).symm.trans (by decide +kernel)
private theorem w108At074Chunk02 : wChunk 1 74 2 = true := (Fast.chunk_eq 1 74 2).symm.trans (by decide +kernel)
private theorem w108At074Chunk03 : wChunk 1 74 3 = true := (Fast.chunk_eq 1 74 3).symm.trans (by decide +kernel)
private theorem w108At074Chunk04 : wChunk 1 74 4 = true := (Fast.chunk_eq 1 74 4).symm.trans (by decide +kernel)
private theorem w108At074Chunk05 : wChunk 1 74 5 = true := (Fast.chunk_eq 1 74 5).symm.trans (by decide +kernel)
private theorem w108At074Chunk06 : wChunk 1 74 6 = true := (Fast.chunk_eq 1 74 6).symm.trans (by decide +kernel)
private theorem w108At074Chunk07 : wChunk 1 74 7 = true := (Fast.chunk_eq 1 74 7).symm.trans (by decide +kernel)
private theorem w108At074Chunk08 : wChunk 1 74 8 = true := (Fast.chunk_eq 1 74 8).symm.trans (by decide +kernel)
private theorem w108At074 : (wTest 1) 74 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 74) = true
  simp only [List.all_cons,List.all_nil,w108At074Chunk00,w108At074Chunk01,w108At074Chunk02,w108At074Chunk03,w108At074Chunk04,w108At074Chunk05,w108At074Chunk06,w108At074Chunk07,w108At074Chunk08,Bool.and_self]
private theorem w108At075Chunk00 : wChunk 1 75 0 = true := (Fast.chunk_eq 1 75 0).symm.trans (by decide +kernel)
private theorem w108At075Chunk01 : wChunk 1 75 1 = true := (Fast.chunk_eq 1 75 1).symm.trans (by decide +kernel)
private theorem w108At075Chunk02 : wChunk 1 75 2 = true := (Fast.chunk_eq 1 75 2).symm.trans (by decide +kernel)
private theorem w108At075Chunk03 : wChunk 1 75 3 = true := (Fast.chunk_eq 1 75 3).symm.trans (by decide +kernel)
private theorem w108At075Chunk04 : wChunk 1 75 4 = true := (Fast.chunk_eq 1 75 4).symm.trans (by decide +kernel)
private theorem w108At075Chunk05 : wChunk 1 75 5 = true := (Fast.chunk_eq 1 75 5).symm.trans (by decide +kernel)
private theorem w108At075Chunk06 : wChunk 1 75 6 = true := (Fast.chunk_eq 1 75 6).symm.trans (by decide +kernel)
private theorem w108At075Chunk07 : wChunk 1 75 7 = true := (Fast.chunk_eq 1 75 7).symm.trans (by decide +kernel)
private theorem w108At075Chunk08 : wChunk 1 75 8 = true := (Fast.chunk_eq 1 75 8).symm.trans (by decide +kernel)
private theorem w108At075 : (wTest 1) 75 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 75) = true
  simp only [List.all_cons,List.all_nil,w108At075Chunk00,w108At075Chunk01,w108At075Chunk02,w108At075Chunk03,w108At075Chunk04,w108At075Chunk05,w108At075Chunk06,w108At075Chunk07,w108At075Chunk08,Bool.and_self]
private theorem w108At076Chunk00 : wChunk 1 76 0 = true := (Fast.chunk_eq 1 76 0).symm.trans (by decide +kernel)
private theorem w108At076Chunk01 : wChunk 1 76 1 = true := (Fast.chunk_eq 1 76 1).symm.trans (by decide +kernel)
private theorem w108At076Chunk02 : wChunk 1 76 2 = true := (Fast.chunk_eq 1 76 2).symm.trans (by decide +kernel)
private theorem w108At076Chunk03 : wChunk 1 76 3 = true := (Fast.chunk_eq 1 76 3).symm.trans (by decide +kernel)
private theorem w108At076Chunk04 : wChunk 1 76 4 = true := (Fast.chunk_eq 1 76 4).symm.trans (by decide +kernel)
private theorem w108At076Chunk05 : wChunk 1 76 5 = true := (Fast.chunk_eq 1 76 5).symm.trans (by decide +kernel)
private theorem w108At076Chunk06 : wChunk 1 76 6 = true := (Fast.chunk_eq 1 76 6).symm.trans (by decide +kernel)
private theorem w108At076Chunk07 : wChunk 1 76 7 = true := (Fast.chunk_eq 1 76 7).symm.trans (by decide +kernel)
private theorem w108At076Chunk08 : wChunk 1 76 8 = true := (Fast.chunk_eq 1 76 8).symm.trans (by decide +kernel)
private theorem w108At076 : (wTest 1) 76 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 76) = true
  simp only [List.all_cons,List.all_nil,w108At076Chunk00,w108At076Chunk01,w108At076Chunk02,w108At076Chunk03,w108At076Chunk04,w108At076Chunk05,w108At076Chunk06,w108At076Chunk07,w108At076Chunk08,Bool.and_self]
private theorem w108At077Chunk00 : wChunk 1 77 0 = true := (Fast.chunk_eq 1 77 0).symm.trans (by decide +kernel)
private theorem w108At077Chunk01 : wChunk 1 77 1 = true := (Fast.chunk_eq 1 77 1).symm.trans (by decide +kernel)
private theorem w108At077Chunk02 : wChunk 1 77 2 = true := (Fast.chunk_eq 1 77 2).symm.trans (by decide +kernel)
private theorem w108At077Chunk03 : wChunk 1 77 3 = true := (Fast.chunk_eq 1 77 3).symm.trans (by decide +kernel)
private theorem w108At077Chunk04 : wChunk 1 77 4 = true := (Fast.chunk_eq 1 77 4).symm.trans (by decide +kernel)
private theorem w108At077Chunk05 : wChunk 1 77 5 = true := (Fast.chunk_eq 1 77 5).symm.trans (by decide +kernel)
private theorem w108At077Chunk06 : wChunk 1 77 6 = true := (Fast.chunk_eq 1 77 6).symm.trans (by decide +kernel)
private theorem w108At077Chunk07 : wChunk 1 77 7 = true := (Fast.chunk_eq 1 77 7).symm.trans (by decide +kernel)
private theorem w108At077 : (wTest 1) 77 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 77) = true
  simp only [List.all_cons,List.all_nil,w108At077Chunk00,w108At077Chunk01,w108At077Chunk02,w108At077Chunk03,w108At077Chunk04,w108At077Chunk05,w108At077Chunk06,w108At077Chunk07,Bool.and_self]
private theorem w108At078Chunk00 : wChunk 1 78 0 = true := (Fast.chunk_eq 1 78 0).symm.trans (by decide +kernel)
private theorem w108At078Chunk01 : wChunk 1 78 1 = true := (Fast.chunk_eq 1 78 1).symm.trans (by decide +kernel)
private theorem w108At078Chunk02 : wChunk 1 78 2 = true := (Fast.chunk_eq 1 78 2).symm.trans (by decide +kernel)
private theorem w108At078Chunk03 : wChunk 1 78 3 = true := (Fast.chunk_eq 1 78 3).symm.trans (by decide +kernel)
private theorem w108At078Chunk04 : wChunk 1 78 4 = true := (Fast.chunk_eq 1 78 4).symm.trans (by decide +kernel)
private theorem w108At078Chunk05 : wChunk 1 78 5 = true := (Fast.chunk_eq 1 78 5).symm.trans (by decide +kernel)
private theorem w108At078Chunk06 : wChunk 1 78 6 = true := (Fast.chunk_eq 1 78 6).symm.trans (by decide +kernel)
private theorem w108At078Chunk07 : wChunk 1 78 7 = true := (Fast.chunk_eq 1 78 7).symm.trans (by decide +kernel)
private theorem w108At078 : (wTest 1) 78 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 78) = true
  simp only [List.all_cons,List.all_nil,w108At078Chunk00,w108At078Chunk01,w108At078Chunk02,w108At078Chunk03,w108At078Chunk04,w108At078Chunk05,w108At078Chunk06,w108At078Chunk07,Bool.and_self]
private theorem w108At079Chunk00 : wChunk 1 79 0 = true := (Fast.chunk_eq 1 79 0).symm.trans (by decide +kernel)
private theorem w108At079Chunk01 : wChunk 1 79 1 = true := (Fast.chunk_eq 1 79 1).symm.trans (by decide +kernel)
private theorem w108At079Chunk02 : wChunk 1 79 2 = true := (Fast.chunk_eq 1 79 2).symm.trans (by decide +kernel)
private theorem w108At079Chunk03 : wChunk 1 79 3 = true := (Fast.chunk_eq 1 79 3).symm.trans (by decide +kernel)
private theorem w108At079Chunk04 : wChunk 1 79 4 = true := (Fast.chunk_eq 1 79 4).symm.trans (by decide +kernel)
private theorem w108At079Chunk05 : wChunk 1 79 5 = true := (Fast.chunk_eq 1 79 5).symm.trans (by decide +kernel)
private theorem w108At079Chunk06 : wChunk 1 79 6 = true := (Fast.chunk_eq 1 79 6).symm.trans (by decide +kernel)
private theorem w108At079Chunk07 : wChunk 1 79 7 = true := (Fast.chunk_eq 1 79 7).symm.trans (by decide +kernel)
private theorem w108At079 : (wTest 1) 79 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 79) = true
  simp only [List.all_cons,List.all_nil,w108At079Chunk00,w108At079Chunk01,w108At079Chunk02,w108At079Chunk03,w108At079Chunk04,w108At079Chunk05,w108At079Chunk06,w108At079Chunk07,Bool.and_self]
private theorem w108At080Chunk00 : wChunk 1 80 0 = true := (Fast.chunk_eq 1 80 0).symm.trans (by decide +kernel)
private theorem w108At080Chunk01 : wChunk 1 80 1 = true := (Fast.chunk_eq 1 80 1).symm.trans (by decide +kernel)
private theorem w108At080Chunk02 : wChunk 1 80 2 = true := (Fast.chunk_eq 1 80 2).symm.trans (by decide +kernel)
private theorem w108At080Chunk03 : wChunk 1 80 3 = true := (Fast.chunk_eq 1 80 3).symm.trans (by decide +kernel)
private theorem w108At080Chunk04 : wChunk 1 80 4 = true := (Fast.chunk_eq 1 80 4).symm.trans (by decide +kernel)
private theorem w108At080Chunk05 : wChunk 1 80 5 = true := (Fast.chunk_eq 1 80 5).symm.trans (by decide +kernel)
private theorem w108At080Chunk06 : wChunk 1 80 6 = true := (Fast.chunk_eq 1 80 6).symm.trans (by decide +kernel)
private theorem w108At080Chunk07 : wChunk 1 80 7 = true := (Fast.chunk_eq 1 80 7).symm.trans (by decide +kernel)
private theorem w108At080 : (wTest 1) 80 = true := by
  change [0,1,2,3,4,5,6,7].all (wChunk 1 80) = true
  simp only [List.all_cons,List.all_nil,w108At080Chunk00,w108At080Chunk01,w108At080Chunk02,w108At080Chunk03,w108At080Chunk04,w108At080Chunk05,w108At080Chunk06,w108At080Chunk07,Bool.and_self]
theorem w108Pass : w108Ids.all (wTest 1) = true := by
  simp only [w108Ids,List.all_cons,List.all_nil,w108At072,w108At073,w108At074,w108At075,w108At076,w108At077,w108At078,w108At079,w108At080,Bool.and_self]

end Frankl.Certificate.Data
