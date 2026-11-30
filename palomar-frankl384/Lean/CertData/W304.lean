module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w304Ids : List ℕ := [36,37,38,39,40,41,42,43,44]
private theorem w304At036Chunk00 : wChunk 3 36 0 = true := (Fast.chunk_eq 3 36 0).symm.trans (by decide +kernel)
private theorem w304At036Chunk01 : wChunk 3 36 1 = true := (Fast.chunk_eq 3 36 1).symm.trans (by decide +kernel)
private theorem w304At036Chunk02 : wChunk 3 36 2 = true := (Fast.chunk_eq 3 36 2).symm.trans (by decide +kernel)
private theorem w304At036Chunk03 : wChunk 3 36 3 = true := (Fast.chunk_eq 3 36 3).symm.trans (by decide +kernel)
private theorem w304At036Chunk04 : wChunk 3 36 4 = true := (Fast.chunk_eq 3 36 4).symm.trans (by decide +kernel)
private theorem w304At036Chunk05 : wChunk 3 36 5 = true := (Fast.chunk_eq 3 36 5).symm.trans (by decide +kernel)
private theorem w304At036Chunk06 : wChunk 3 36 6 = true := (Fast.chunk_eq 3 36 6).symm.trans (by decide +kernel)
private theorem w304At036Chunk07 : wChunk 3 36 7 = true := (Fast.chunk_eq 3 36 7).symm.trans (by decide +kernel)
private theorem w304At036Chunk08 : wChunk 3 36 8 = true := (Fast.chunk_eq 3 36 8).symm.trans (by decide +kernel)
private theorem w304At036Chunk09 : wChunk 3 36 9 = true := (Fast.chunk_eq 3 36 9).symm.trans (by decide +kernel)
private theorem w304At036Chunk10 : wChunk 3 36 10 = true := (Fast.chunk_eq 3 36 10).symm.trans (by decide +kernel)
private theorem w304At036Chunk11 : wChunk 3 36 11 = true := (Fast.chunk_eq 3 36 11).symm.trans (by decide +kernel)
private theorem w304At036Chunk12 : wChunk 3 36 12 = true := (Fast.chunk_eq 3 36 12).symm.trans (by decide +kernel)
private theorem w304At036Chunk13 : wChunk 3 36 13 = true := (Fast.chunk_eq 3 36 13).symm.trans (by decide +kernel)
private theorem w304At036 : (wTest 3) 36 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 3 36) = true
  simp only [List.all_cons,List.all_nil,w304At036Chunk00,w304At036Chunk01,w304At036Chunk02,w304At036Chunk03,w304At036Chunk04,w304At036Chunk05,w304At036Chunk06,w304At036Chunk07,w304At036Chunk08,w304At036Chunk09,w304At036Chunk10,w304At036Chunk11,w304At036Chunk12,w304At036Chunk13,Bool.and_self]
private theorem w304At037Chunk00 : wChunk 3 37 0 = true := (Fast.chunk_eq 3 37 0).symm.trans (by decide +kernel)
private theorem w304At037Chunk01 : wChunk 3 37 1 = true := (Fast.chunk_eq 3 37 1).symm.trans (by decide +kernel)
private theorem w304At037Chunk02 : wChunk 3 37 2 = true := (Fast.chunk_eq 3 37 2).symm.trans (by decide +kernel)
private theorem w304At037Chunk03 : wChunk 3 37 3 = true := (Fast.chunk_eq 3 37 3).symm.trans (by decide +kernel)
private theorem w304At037Chunk04 : wChunk 3 37 4 = true := (Fast.chunk_eq 3 37 4).symm.trans (by decide +kernel)
private theorem w304At037Chunk05 : wChunk 3 37 5 = true := (Fast.chunk_eq 3 37 5).symm.trans (by decide +kernel)
private theorem w304At037Chunk06 : wChunk 3 37 6 = true := (Fast.chunk_eq 3 37 6).symm.trans (by decide +kernel)
private theorem w304At037Chunk07 : wChunk 3 37 7 = true := (Fast.chunk_eq 3 37 7).symm.trans (by decide +kernel)
private theorem w304At037Chunk08 : wChunk 3 37 8 = true := (Fast.chunk_eq 3 37 8).symm.trans (by decide +kernel)
private theorem w304At037Chunk09 : wChunk 3 37 9 = true := (Fast.chunk_eq 3 37 9).symm.trans (by decide +kernel)
private theorem w304At037Chunk10 : wChunk 3 37 10 = true := (Fast.chunk_eq 3 37 10).symm.trans (by decide +kernel)
private theorem w304At037Chunk11 : wChunk 3 37 11 = true := (Fast.chunk_eq 3 37 11).symm.trans (by decide +kernel)
private theorem w304At037Chunk12 : wChunk 3 37 12 = true := (Fast.chunk_eq 3 37 12).symm.trans (by decide +kernel)
private theorem w304At037 : (wTest 3) 37 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 37) = true
  simp only [List.all_cons,List.all_nil,w304At037Chunk00,w304At037Chunk01,w304At037Chunk02,w304At037Chunk03,w304At037Chunk04,w304At037Chunk05,w304At037Chunk06,w304At037Chunk07,w304At037Chunk08,w304At037Chunk09,w304At037Chunk10,w304At037Chunk11,w304At037Chunk12,Bool.and_self]
private theorem w304At038Chunk00 : wChunk 3 38 0 = true := (Fast.chunk_eq 3 38 0).symm.trans (by decide +kernel)
private theorem w304At038Chunk01 : wChunk 3 38 1 = true := (Fast.chunk_eq 3 38 1).symm.trans (by decide +kernel)
private theorem w304At038Chunk02 : wChunk 3 38 2 = true := (Fast.chunk_eq 3 38 2).symm.trans (by decide +kernel)
private theorem w304At038Chunk03 : wChunk 3 38 3 = true := (Fast.chunk_eq 3 38 3).symm.trans (by decide +kernel)
private theorem w304At038Chunk04 : wChunk 3 38 4 = true := (Fast.chunk_eq 3 38 4).symm.trans (by decide +kernel)
private theorem w304At038Chunk05 : wChunk 3 38 5 = true := (Fast.chunk_eq 3 38 5).symm.trans (by decide +kernel)
private theorem w304At038Chunk06 : wChunk 3 38 6 = true := (Fast.chunk_eq 3 38 6).symm.trans (by decide +kernel)
private theorem w304At038Chunk07 : wChunk 3 38 7 = true := (Fast.chunk_eq 3 38 7).symm.trans (by decide +kernel)
private theorem w304At038Chunk08 : wChunk 3 38 8 = true := (Fast.chunk_eq 3 38 8).symm.trans (by decide +kernel)
private theorem w304At038Chunk09 : wChunk 3 38 9 = true := (Fast.chunk_eq 3 38 9).symm.trans (by decide +kernel)
private theorem w304At038Chunk10 : wChunk 3 38 10 = true := (Fast.chunk_eq 3 38 10).symm.trans (by decide +kernel)
private theorem w304At038Chunk11 : wChunk 3 38 11 = true := (Fast.chunk_eq 3 38 11).symm.trans (by decide +kernel)
private theorem w304At038Chunk12 : wChunk 3 38 12 = true := (Fast.chunk_eq 3 38 12).symm.trans (by decide +kernel)
private theorem w304At038 : (wTest 3) 38 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 38) = true
  simp only [List.all_cons,List.all_nil,w304At038Chunk00,w304At038Chunk01,w304At038Chunk02,w304At038Chunk03,w304At038Chunk04,w304At038Chunk05,w304At038Chunk06,w304At038Chunk07,w304At038Chunk08,w304At038Chunk09,w304At038Chunk10,w304At038Chunk11,w304At038Chunk12,Bool.and_self]
private theorem w304At039Chunk00 : wChunk 3 39 0 = true := (Fast.chunk_eq 3 39 0).symm.trans (by decide +kernel)
private theorem w304At039Chunk01 : wChunk 3 39 1 = true := (Fast.chunk_eq 3 39 1).symm.trans (by decide +kernel)
private theorem w304At039Chunk02 : wChunk 3 39 2 = true := (Fast.chunk_eq 3 39 2).symm.trans (by decide +kernel)
private theorem w304At039Chunk03 : wChunk 3 39 3 = true := (Fast.chunk_eq 3 39 3).symm.trans (by decide +kernel)
private theorem w304At039Chunk04 : wChunk 3 39 4 = true := (Fast.chunk_eq 3 39 4).symm.trans (by decide +kernel)
private theorem w304At039Chunk05 : wChunk 3 39 5 = true := (Fast.chunk_eq 3 39 5).symm.trans (by decide +kernel)
private theorem w304At039Chunk06 : wChunk 3 39 6 = true := (Fast.chunk_eq 3 39 6).symm.trans (by decide +kernel)
private theorem w304At039Chunk07 : wChunk 3 39 7 = true := (Fast.chunk_eq 3 39 7).symm.trans (by decide +kernel)
private theorem w304At039Chunk08 : wChunk 3 39 8 = true := (Fast.chunk_eq 3 39 8).symm.trans (by decide +kernel)
private theorem w304At039Chunk09 : wChunk 3 39 9 = true := (Fast.chunk_eq 3 39 9).symm.trans (by decide +kernel)
private theorem w304At039Chunk10 : wChunk 3 39 10 = true := (Fast.chunk_eq 3 39 10).symm.trans (by decide +kernel)
private theorem w304At039Chunk11 : wChunk 3 39 11 = true := (Fast.chunk_eq 3 39 11).symm.trans (by decide +kernel)
private theorem w304At039Chunk12 : wChunk 3 39 12 = true := (Fast.chunk_eq 3 39 12).symm.trans (by decide +kernel)
private theorem w304At039 : (wTest 3) 39 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 39) = true
  simp only [List.all_cons,List.all_nil,w304At039Chunk00,w304At039Chunk01,w304At039Chunk02,w304At039Chunk03,w304At039Chunk04,w304At039Chunk05,w304At039Chunk06,w304At039Chunk07,w304At039Chunk08,w304At039Chunk09,w304At039Chunk10,w304At039Chunk11,w304At039Chunk12,Bool.and_self]
private theorem w304At040Chunk00 : wChunk 3 40 0 = true := (Fast.chunk_eq 3 40 0).symm.trans (by decide +kernel)
private theorem w304At040Chunk01 : wChunk 3 40 1 = true := (Fast.chunk_eq 3 40 1).symm.trans (by decide +kernel)
private theorem w304At040Chunk02 : wChunk 3 40 2 = true := (Fast.chunk_eq 3 40 2).symm.trans (by decide +kernel)
private theorem w304At040Chunk03 : wChunk 3 40 3 = true := (Fast.chunk_eq 3 40 3).symm.trans (by decide +kernel)
private theorem w304At040Chunk04 : wChunk 3 40 4 = true := (Fast.chunk_eq 3 40 4).symm.trans (by decide +kernel)
private theorem w304At040Chunk05 : wChunk 3 40 5 = true := (Fast.chunk_eq 3 40 5).symm.trans (by decide +kernel)
private theorem w304At040Chunk06 : wChunk 3 40 6 = true := (Fast.chunk_eq 3 40 6).symm.trans (by decide +kernel)
private theorem w304At040Chunk07 : wChunk 3 40 7 = true := (Fast.chunk_eq 3 40 7).symm.trans (by decide +kernel)
private theorem w304At040Chunk08 : wChunk 3 40 8 = true := (Fast.chunk_eq 3 40 8).symm.trans (by decide +kernel)
private theorem w304At040Chunk09 : wChunk 3 40 9 = true := (Fast.chunk_eq 3 40 9).symm.trans (by decide +kernel)
private theorem w304At040Chunk10 : wChunk 3 40 10 = true := (Fast.chunk_eq 3 40 10).symm.trans (by decide +kernel)
private theorem w304At040Chunk11 : wChunk 3 40 11 = true := (Fast.chunk_eq 3 40 11).symm.trans (by decide +kernel)
private theorem w304At040Chunk12 : wChunk 3 40 12 = true := (Fast.chunk_eq 3 40 12).symm.trans (by decide +kernel)
private theorem w304At040 : (wTest 3) 40 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 40) = true
  simp only [List.all_cons,List.all_nil,w304At040Chunk00,w304At040Chunk01,w304At040Chunk02,w304At040Chunk03,w304At040Chunk04,w304At040Chunk05,w304At040Chunk06,w304At040Chunk07,w304At040Chunk08,w304At040Chunk09,w304At040Chunk10,w304At040Chunk11,w304At040Chunk12,Bool.and_self]
private theorem w304At041Chunk00 : wChunk 3 41 0 = true := (Fast.chunk_eq 3 41 0).symm.trans (by decide +kernel)
private theorem w304At041Chunk01 : wChunk 3 41 1 = true := (Fast.chunk_eq 3 41 1).symm.trans (by decide +kernel)
private theorem w304At041Chunk02 : wChunk 3 41 2 = true := (Fast.chunk_eq 3 41 2).symm.trans (by decide +kernel)
private theorem w304At041Chunk03 : wChunk 3 41 3 = true := (Fast.chunk_eq 3 41 3).symm.trans (by decide +kernel)
private theorem w304At041Chunk04 : wChunk 3 41 4 = true := (Fast.chunk_eq 3 41 4).symm.trans (by decide +kernel)
private theorem w304At041Chunk05 : wChunk 3 41 5 = true := (Fast.chunk_eq 3 41 5).symm.trans (by decide +kernel)
private theorem w304At041Chunk06 : wChunk 3 41 6 = true := (Fast.chunk_eq 3 41 6).symm.trans (by decide +kernel)
private theorem w304At041Chunk07 : wChunk 3 41 7 = true := (Fast.chunk_eq 3 41 7).symm.trans (by decide +kernel)
private theorem w304At041Chunk08 : wChunk 3 41 8 = true := (Fast.chunk_eq 3 41 8).symm.trans (by decide +kernel)
private theorem w304At041Chunk09 : wChunk 3 41 9 = true := (Fast.chunk_eq 3 41 9).symm.trans (by decide +kernel)
private theorem w304At041Chunk10 : wChunk 3 41 10 = true := (Fast.chunk_eq 3 41 10).symm.trans (by decide +kernel)
private theorem w304At041Chunk11 : wChunk 3 41 11 = true := (Fast.chunk_eq 3 41 11).symm.trans (by decide +kernel)
private theorem w304At041Chunk12 : wChunk 3 41 12 = true := (Fast.chunk_eq 3 41 12).symm.trans (by decide +kernel)
private theorem w304At041 : (wTest 3) 41 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 41) = true
  simp only [List.all_cons,List.all_nil,w304At041Chunk00,w304At041Chunk01,w304At041Chunk02,w304At041Chunk03,w304At041Chunk04,w304At041Chunk05,w304At041Chunk06,w304At041Chunk07,w304At041Chunk08,w304At041Chunk09,w304At041Chunk10,w304At041Chunk11,w304At041Chunk12,Bool.and_self]
private theorem w304At042Chunk00 : wChunk 3 42 0 = true := (Fast.chunk_eq 3 42 0).symm.trans (by decide +kernel)
private theorem w304At042Chunk01 : wChunk 3 42 1 = true := (Fast.chunk_eq 3 42 1).symm.trans (by decide +kernel)
private theorem w304At042Chunk02 : wChunk 3 42 2 = true := (Fast.chunk_eq 3 42 2).symm.trans (by decide +kernel)
private theorem w304At042Chunk03 : wChunk 3 42 3 = true := (Fast.chunk_eq 3 42 3).symm.trans (by decide +kernel)
private theorem w304At042Chunk04 : wChunk 3 42 4 = true := (Fast.chunk_eq 3 42 4).symm.trans (by decide +kernel)
private theorem w304At042Chunk05 : wChunk 3 42 5 = true := (Fast.chunk_eq 3 42 5).symm.trans (by decide +kernel)
private theorem w304At042Chunk06 : wChunk 3 42 6 = true := (Fast.chunk_eq 3 42 6).symm.trans (by decide +kernel)
private theorem w304At042Chunk07 : wChunk 3 42 7 = true := (Fast.chunk_eq 3 42 7).symm.trans (by decide +kernel)
private theorem w304At042Chunk08 : wChunk 3 42 8 = true := (Fast.chunk_eq 3 42 8).symm.trans (by decide +kernel)
private theorem w304At042Chunk09 : wChunk 3 42 9 = true := (Fast.chunk_eq 3 42 9).symm.trans (by decide +kernel)
private theorem w304At042Chunk10 : wChunk 3 42 10 = true := (Fast.chunk_eq 3 42 10).symm.trans (by decide +kernel)
private theorem w304At042Chunk11 : wChunk 3 42 11 = true := (Fast.chunk_eq 3 42 11).symm.trans (by decide +kernel)
private theorem w304At042Chunk12 : wChunk 3 42 12 = true := (Fast.chunk_eq 3 42 12).symm.trans (by decide +kernel)
private theorem w304At042 : (wTest 3) 42 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 42) = true
  simp only [List.all_cons,List.all_nil,w304At042Chunk00,w304At042Chunk01,w304At042Chunk02,w304At042Chunk03,w304At042Chunk04,w304At042Chunk05,w304At042Chunk06,w304At042Chunk07,w304At042Chunk08,w304At042Chunk09,w304At042Chunk10,w304At042Chunk11,w304At042Chunk12,Bool.and_self]
private theorem w304At043Chunk00 : wChunk 3 43 0 = true := (Fast.chunk_eq 3 43 0).symm.trans (by decide +kernel)
private theorem w304At043Chunk01 : wChunk 3 43 1 = true := (Fast.chunk_eq 3 43 1).symm.trans (by decide +kernel)
private theorem w304At043Chunk02 : wChunk 3 43 2 = true := (Fast.chunk_eq 3 43 2).symm.trans (by decide +kernel)
private theorem w304At043Chunk03 : wChunk 3 43 3 = true := (Fast.chunk_eq 3 43 3).symm.trans (by decide +kernel)
private theorem w304At043Chunk04 : wChunk 3 43 4 = true := (Fast.chunk_eq 3 43 4).symm.trans (by decide +kernel)
private theorem w304At043Chunk05 : wChunk 3 43 5 = true := (Fast.chunk_eq 3 43 5).symm.trans (by decide +kernel)
private theorem w304At043Chunk06 : wChunk 3 43 6 = true := (Fast.chunk_eq 3 43 6).symm.trans (by decide +kernel)
private theorem w304At043Chunk07 : wChunk 3 43 7 = true := (Fast.chunk_eq 3 43 7).symm.trans (by decide +kernel)
private theorem w304At043Chunk08 : wChunk 3 43 8 = true := (Fast.chunk_eq 3 43 8).symm.trans (by decide +kernel)
private theorem w304At043Chunk09 : wChunk 3 43 9 = true := (Fast.chunk_eq 3 43 9).symm.trans (by decide +kernel)
private theorem w304At043Chunk10 : wChunk 3 43 10 = true := (Fast.chunk_eq 3 43 10).symm.trans (by decide +kernel)
private theorem w304At043Chunk11 : wChunk 3 43 11 = true := (Fast.chunk_eq 3 43 11).symm.trans (by decide +kernel)
private theorem w304At043Chunk12 : wChunk 3 43 12 = true := (Fast.chunk_eq 3 43 12).symm.trans (by decide +kernel)
private theorem w304At043 : (wTest 3) 43 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 43) = true
  simp only [List.all_cons,List.all_nil,w304At043Chunk00,w304At043Chunk01,w304At043Chunk02,w304At043Chunk03,w304At043Chunk04,w304At043Chunk05,w304At043Chunk06,w304At043Chunk07,w304At043Chunk08,w304At043Chunk09,w304At043Chunk10,w304At043Chunk11,w304At043Chunk12,Bool.and_self]
private theorem w304At044Chunk00 : wChunk 3 44 0 = true := (Fast.chunk_eq 3 44 0).symm.trans (by decide +kernel)
private theorem w304At044Chunk01 : wChunk 3 44 1 = true := (Fast.chunk_eq 3 44 1).symm.trans (by decide +kernel)
private theorem w304At044Chunk02 : wChunk 3 44 2 = true := (Fast.chunk_eq 3 44 2).symm.trans (by decide +kernel)
private theorem w304At044Chunk03 : wChunk 3 44 3 = true := (Fast.chunk_eq 3 44 3).symm.trans (by decide +kernel)
private theorem w304At044Chunk04 : wChunk 3 44 4 = true := (Fast.chunk_eq 3 44 4).symm.trans (by decide +kernel)
private theorem w304At044Chunk05 : wChunk 3 44 5 = true := (Fast.chunk_eq 3 44 5).symm.trans (by decide +kernel)
private theorem w304At044Chunk06 : wChunk 3 44 6 = true := (Fast.chunk_eq 3 44 6).symm.trans (by decide +kernel)
private theorem w304At044Chunk07 : wChunk 3 44 7 = true := (Fast.chunk_eq 3 44 7).symm.trans (by decide +kernel)
private theorem w304At044Chunk08 : wChunk 3 44 8 = true := (Fast.chunk_eq 3 44 8).symm.trans (by decide +kernel)
private theorem w304At044Chunk09 : wChunk 3 44 9 = true := (Fast.chunk_eq 3 44 9).symm.trans (by decide +kernel)
private theorem w304At044Chunk10 : wChunk 3 44 10 = true := (Fast.chunk_eq 3 44 10).symm.trans (by decide +kernel)
private theorem w304At044Chunk11 : wChunk 3 44 11 = true := (Fast.chunk_eq 3 44 11).symm.trans (by decide +kernel)
private theorem w304At044Chunk12 : wChunk 3 44 12 = true := (Fast.chunk_eq 3 44 12).symm.trans (by decide +kernel)
private theorem w304At044 : (wTest 3) 44 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 3 44) = true
  simp only [List.all_cons,List.all_nil,w304At044Chunk00,w304At044Chunk01,w304At044Chunk02,w304At044Chunk03,w304At044Chunk04,w304At044Chunk05,w304At044Chunk06,w304At044Chunk07,w304At044Chunk08,w304At044Chunk09,w304At044Chunk10,w304At044Chunk11,w304At044Chunk12,Bool.and_self]
theorem w304Pass : w304Ids.all (wTest 3) = true := by
  simp only [w304Ids,List.all_cons,List.all_nil,w304At036,w304At037,w304At038,w304At039,w304At040,w304At041,w304At042,w304At043,w304At044,Bool.and_self]

end Frankl.Certificate.Data
