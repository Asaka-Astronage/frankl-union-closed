module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w104Ids : List ℕ := [36,37,38,39,40,41,42,43,44]
private theorem w104At036Chunk00 : wChunk 1 36 0 = true := (Fast.chunk_eq 1 36 0).symm.trans (by decide +kernel)
private theorem w104At036Chunk01 : wChunk 1 36 1 = true := (Fast.chunk_eq 1 36 1).symm.trans (by decide +kernel)
private theorem w104At036Chunk02 : wChunk 1 36 2 = true := (Fast.chunk_eq 1 36 2).symm.trans (by decide +kernel)
private theorem w104At036Chunk03 : wChunk 1 36 3 = true := (Fast.chunk_eq 1 36 3).symm.trans (by decide +kernel)
private theorem w104At036Chunk04 : wChunk 1 36 4 = true := (Fast.chunk_eq 1 36 4).symm.trans (by decide +kernel)
private theorem w104At036Chunk05 : wChunk 1 36 5 = true := (Fast.chunk_eq 1 36 5).symm.trans (by decide +kernel)
private theorem w104At036Chunk06 : wChunk 1 36 6 = true := (Fast.chunk_eq 1 36 6).symm.trans (by decide +kernel)
private theorem w104At036Chunk07 : wChunk 1 36 7 = true := (Fast.chunk_eq 1 36 7).symm.trans (by decide +kernel)
private theorem w104At036Chunk08 : wChunk 1 36 8 = true := (Fast.chunk_eq 1 36 8).symm.trans (by decide +kernel)
private theorem w104At036Chunk09 : wChunk 1 36 9 = true := (Fast.chunk_eq 1 36 9).symm.trans (by decide +kernel)
private theorem w104At036Chunk10 : wChunk 1 36 10 = true := (Fast.chunk_eq 1 36 10).symm.trans (by decide +kernel)
private theorem w104At036Chunk11 : wChunk 1 36 11 = true := (Fast.chunk_eq 1 36 11).symm.trans (by decide +kernel)
private theorem w104At036Chunk12 : wChunk 1 36 12 = true := (Fast.chunk_eq 1 36 12).symm.trans (by decide +kernel)
private theorem w104At036Chunk13 : wChunk 1 36 13 = true := (Fast.chunk_eq 1 36 13).symm.trans (by decide +kernel)
private theorem w104At036 : (wTest 1) 36 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 1 36) = true
  simp only [List.all_cons,List.all_nil,w104At036Chunk00,w104At036Chunk01,w104At036Chunk02,w104At036Chunk03,w104At036Chunk04,w104At036Chunk05,w104At036Chunk06,w104At036Chunk07,w104At036Chunk08,w104At036Chunk09,w104At036Chunk10,w104At036Chunk11,w104At036Chunk12,w104At036Chunk13,Bool.and_self]
private theorem w104At037Chunk00 : wChunk 1 37 0 = true := (Fast.chunk_eq 1 37 0).symm.trans (by decide +kernel)
private theorem w104At037Chunk01 : wChunk 1 37 1 = true := (Fast.chunk_eq 1 37 1).symm.trans (by decide +kernel)
private theorem w104At037Chunk02 : wChunk 1 37 2 = true := (Fast.chunk_eq 1 37 2).symm.trans (by decide +kernel)
private theorem w104At037Chunk03 : wChunk 1 37 3 = true := (Fast.chunk_eq 1 37 3).symm.trans (by decide +kernel)
private theorem w104At037Chunk04 : wChunk 1 37 4 = true := (Fast.chunk_eq 1 37 4).symm.trans (by decide +kernel)
private theorem w104At037Chunk05 : wChunk 1 37 5 = true := (Fast.chunk_eq 1 37 5).symm.trans (by decide +kernel)
private theorem w104At037Chunk06 : wChunk 1 37 6 = true := (Fast.chunk_eq 1 37 6).symm.trans (by decide +kernel)
private theorem w104At037Chunk07 : wChunk 1 37 7 = true := (Fast.chunk_eq 1 37 7).symm.trans (by decide +kernel)
private theorem w104At037Chunk08 : wChunk 1 37 8 = true := (Fast.chunk_eq 1 37 8).symm.trans (by decide +kernel)
private theorem w104At037Chunk09 : wChunk 1 37 9 = true := (Fast.chunk_eq 1 37 9).symm.trans (by decide +kernel)
private theorem w104At037Chunk10 : wChunk 1 37 10 = true := (Fast.chunk_eq 1 37 10).symm.trans (by decide +kernel)
private theorem w104At037Chunk11 : wChunk 1 37 11 = true := (Fast.chunk_eq 1 37 11).symm.trans (by decide +kernel)
private theorem w104At037Chunk12 : wChunk 1 37 12 = true := (Fast.chunk_eq 1 37 12).symm.trans (by decide +kernel)
private theorem w104At037 : (wTest 1) 37 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 37) = true
  simp only [List.all_cons,List.all_nil,w104At037Chunk00,w104At037Chunk01,w104At037Chunk02,w104At037Chunk03,w104At037Chunk04,w104At037Chunk05,w104At037Chunk06,w104At037Chunk07,w104At037Chunk08,w104At037Chunk09,w104At037Chunk10,w104At037Chunk11,w104At037Chunk12,Bool.and_self]
private theorem w104At038Chunk00 : wChunk 1 38 0 = true := (Fast.chunk_eq 1 38 0).symm.trans (by decide +kernel)
private theorem w104At038Chunk01 : wChunk 1 38 1 = true := (Fast.chunk_eq 1 38 1).symm.trans (by decide +kernel)
private theorem w104At038Chunk02 : wChunk 1 38 2 = true := (Fast.chunk_eq 1 38 2).symm.trans (by decide +kernel)
private theorem w104At038Chunk03 : wChunk 1 38 3 = true := (Fast.chunk_eq 1 38 3).symm.trans (by decide +kernel)
private theorem w104At038Chunk04 : wChunk 1 38 4 = true := (Fast.chunk_eq 1 38 4).symm.trans (by decide +kernel)
private theorem w104At038Chunk05 : wChunk 1 38 5 = true := (Fast.chunk_eq 1 38 5).symm.trans (by decide +kernel)
private theorem w104At038Chunk06 : wChunk 1 38 6 = true := (Fast.chunk_eq 1 38 6).symm.trans (by decide +kernel)
private theorem w104At038Chunk07 : wChunk 1 38 7 = true := (Fast.chunk_eq 1 38 7).symm.trans (by decide +kernel)
private theorem w104At038Chunk08 : wChunk 1 38 8 = true := (Fast.chunk_eq 1 38 8).symm.trans (by decide +kernel)
private theorem w104At038Chunk09 : wChunk 1 38 9 = true := (Fast.chunk_eq 1 38 9).symm.trans (by decide +kernel)
private theorem w104At038Chunk10 : wChunk 1 38 10 = true := (Fast.chunk_eq 1 38 10).symm.trans (by decide +kernel)
private theorem w104At038Chunk11 : wChunk 1 38 11 = true := (Fast.chunk_eq 1 38 11).symm.trans (by decide +kernel)
private theorem w104At038Chunk12 : wChunk 1 38 12 = true := (Fast.chunk_eq 1 38 12).symm.trans (by decide +kernel)
private theorem w104At038 : (wTest 1) 38 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 38) = true
  simp only [List.all_cons,List.all_nil,w104At038Chunk00,w104At038Chunk01,w104At038Chunk02,w104At038Chunk03,w104At038Chunk04,w104At038Chunk05,w104At038Chunk06,w104At038Chunk07,w104At038Chunk08,w104At038Chunk09,w104At038Chunk10,w104At038Chunk11,w104At038Chunk12,Bool.and_self]
private theorem w104At039Chunk00 : wChunk 1 39 0 = true := (Fast.chunk_eq 1 39 0).symm.trans (by decide +kernel)
private theorem w104At039Chunk01 : wChunk 1 39 1 = true := (Fast.chunk_eq 1 39 1).symm.trans (by decide +kernel)
private theorem w104At039Chunk02 : wChunk 1 39 2 = true := (Fast.chunk_eq 1 39 2).symm.trans (by decide +kernel)
private theorem w104At039Chunk03 : wChunk 1 39 3 = true := (Fast.chunk_eq 1 39 3).symm.trans (by decide +kernel)
private theorem w104At039Chunk04 : wChunk 1 39 4 = true := (Fast.chunk_eq 1 39 4).symm.trans (by decide +kernel)
private theorem w104At039Chunk05 : wChunk 1 39 5 = true := (Fast.chunk_eq 1 39 5).symm.trans (by decide +kernel)
private theorem w104At039Chunk06 : wChunk 1 39 6 = true := (Fast.chunk_eq 1 39 6).symm.trans (by decide +kernel)
private theorem w104At039Chunk07 : wChunk 1 39 7 = true := (Fast.chunk_eq 1 39 7).symm.trans (by decide +kernel)
private theorem w104At039Chunk08 : wChunk 1 39 8 = true := (Fast.chunk_eq 1 39 8).symm.trans (by decide +kernel)
private theorem w104At039Chunk09 : wChunk 1 39 9 = true := (Fast.chunk_eq 1 39 9).symm.trans (by decide +kernel)
private theorem w104At039Chunk10 : wChunk 1 39 10 = true := (Fast.chunk_eq 1 39 10).symm.trans (by decide +kernel)
private theorem w104At039Chunk11 : wChunk 1 39 11 = true := (Fast.chunk_eq 1 39 11).symm.trans (by decide +kernel)
private theorem w104At039Chunk12 : wChunk 1 39 12 = true := (Fast.chunk_eq 1 39 12).symm.trans (by decide +kernel)
private theorem w104At039 : (wTest 1) 39 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 39) = true
  simp only [List.all_cons,List.all_nil,w104At039Chunk00,w104At039Chunk01,w104At039Chunk02,w104At039Chunk03,w104At039Chunk04,w104At039Chunk05,w104At039Chunk06,w104At039Chunk07,w104At039Chunk08,w104At039Chunk09,w104At039Chunk10,w104At039Chunk11,w104At039Chunk12,Bool.and_self]
private theorem w104At040Chunk00 : wChunk 1 40 0 = true := (Fast.chunk_eq 1 40 0).symm.trans (by decide +kernel)
private theorem w104At040Chunk01 : wChunk 1 40 1 = true := (Fast.chunk_eq 1 40 1).symm.trans (by decide +kernel)
private theorem w104At040Chunk02 : wChunk 1 40 2 = true := (Fast.chunk_eq 1 40 2).symm.trans (by decide +kernel)
private theorem w104At040Chunk03 : wChunk 1 40 3 = true := (Fast.chunk_eq 1 40 3).symm.trans (by decide +kernel)
private theorem w104At040Chunk04 : wChunk 1 40 4 = true := (Fast.chunk_eq 1 40 4).symm.trans (by decide +kernel)
private theorem w104At040Chunk05 : wChunk 1 40 5 = true := (Fast.chunk_eq 1 40 5).symm.trans (by decide +kernel)
private theorem w104At040Chunk06 : wChunk 1 40 6 = true := (Fast.chunk_eq 1 40 6).symm.trans (by decide +kernel)
private theorem w104At040Chunk07 : wChunk 1 40 7 = true := (Fast.chunk_eq 1 40 7).symm.trans (by decide +kernel)
private theorem w104At040Chunk08 : wChunk 1 40 8 = true := (Fast.chunk_eq 1 40 8).symm.trans (by decide +kernel)
private theorem w104At040Chunk09 : wChunk 1 40 9 = true := (Fast.chunk_eq 1 40 9).symm.trans (by decide +kernel)
private theorem w104At040Chunk10 : wChunk 1 40 10 = true := (Fast.chunk_eq 1 40 10).symm.trans (by decide +kernel)
private theorem w104At040Chunk11 : wChunk 1 40 11 = true := (Fast.chunk_eq 1 40 11).symm.trans (by decide +kernel)
private theorem w104At040Chunk12 : wChunk 1 40 12 = true := (Fast.chunk_eq 1 40 12).symm.trans (by decide +kernel)
private theorem w104At040 : (wTest 1) 40 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 40) = true
  simp only [List.all_cons,List.all_nil,w104At040Chunk00,w104At040Chunk01,w104At040Chunk02,w104At040Chunk03,w104At040Chunk04,w104At040Chunk05,w104At040Chunk06,w104At040Chunk07,w104At040Chunk08,w104At040Chunk09,w104At040Chunk10,w104At040Chunk11,w104At040Chunk12,Bool.and_self]
private theorem w104At041Chunk00 : wChunk 1 41 0 = true := (Fast.chunk_eq 1 41 0).symm.trans (by decide +kernel)
private theorem w104At041Chunk01 : wChunk 1 41 1 = true := (Fast.chunk_eq 1 41 1).symm.trans (by decide +kernel)
private theorem w104At041Chunk02 : wChunk 1 41 2 = true := (Fast.chunk_eq 1 41 2).symm.trans (by decide +kernel)
private theorem w104At041Chunk03 : wChunk 1 41 3 = true := (Fast.chunk_eq 1 41 3).symm.trans (by decide +kernel)
private theorem w104At041Chunk04 : wChunk 1 41 4 = true := (Fast.chunk_eq 1 41 4).symm.trans (by decide +kernel)
private theorem w104At041Chunk05 : wChunk 1 41 5 = true := (Fast.chunk_eq 1 41 5).symm.trans (by decide +kernel)
private theorem w104At041Chunk06 : wChunk 1 41 6 = true := (Fast.chunk_eq 1 41 6).symm.trans (by decide +kernel)
private theorem w104At041Chunk07 : wChunk 1 41 7 = true := (Fast.chunk_eq 1 41 7).symm.trans (by decide +kernel)
private theorem w104At041Chunk08 : wChunk 1 41 8 = true := (Fast.chunk_eq 1 41 8).symm.trans (by decide +kernel)
private theorem w104At041Chunk09 : wChunk 1 41 9 = true := (Fast.chunk_eq 1 41 9).symm.trans (by decide +kernel)
private theorem w104At041Chunk10 : wChunk 1 41 10 = true := (Fast.chunk_eq 1 41 10).symm.trans (by decide +kernel)
private theorem w104At041Chunk11 : wChunk 1 41 11 = true := (Fast.chunk_eq 1 41 11).symm.trans (by decide +kernel)
private theorem w104At041Chunk12 : wChunk 1 41 12 = true := (Fast.chunk_eq 1 41 12).symm.trans (by decide +kernel)
private theorem w104At041 : (wTest 1) 41 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 41) = true
  simp only [List.all_cons,List.all_nil,w104At041Chunk00,w104At041Chunk01,w104At041Chunk02,w104At041Chunk03,w104At041Chunk04,w104At041Chunk05,w104At041Chunk06,w104At041Chunk07,w104At041Chunk08,w104At041Chunk09,w104At041Chunk10,w104At041Chunk11,w104At041Chunk12,Bool.and_self]
private theorem w104At042Chunk00 : wChunk 1 42 0 = true := (Fast.chunk_eq 1 42 0).symm.trans (by decide +kernel)
private theorem w104At042Chunk01 : wChunk 1 42 1 = true := (Fast.chunk_eq 1 42 1).symm.trans (by decide +kernel)
private theorem w104At042Chunk02 : wChunk 1 42 2 = true := (Fast.chunk_eq 1 42 2).symm.trans (by decide +kernel)
private theorem w104At042Chunk03 : wChunk 1 42 3 = true := (Fast.chunk_eq 1 42 3).symm.trans (by decide +kernel)
private theorem w104At042Chunk04 : wChunk 1 42 4 = true := (Fast.chunk_eq 1 42 4).symm.trans (by decide +kernel)
private theorem w104At042Chunk05 : wChunk 1 42 5 = true := (Fast.chunk_eq 1 42 5).symm.trans (by decide +kernel)
private theorem w104At042Chunk06 : wChunk 1 42 6 = true := (Fast.chunk_eq 1 42 6).symm.trans (by decide +kernel)
private theorem w104At042Chunk07 : wChunk 1 42 7 = true := (Fast.chunk_eq 1 42 7).symm.trans (by decide +kernel)
private theorem w104At042Chunk08 : wChunk 1 42 8 = true := (Fast.chunk_eq 1 42 8).symm.trans (by decide +kernel)
private theorem w104At042Chunk09 : wChunk 1 42 9 = true := (Fast.chunk_eq 1 42 9).symm.trans (by decide +kernel)
private theorem w104At042Chunk10 : wChunk 1 42 10 = true := (Fast.chunk_eq 1 42 10).symm.trans (by decide +kernel)
private theorem w104At042Chunk11 : wChunk 1 42 11 = true := (Fast.chunk_eq 1 42 11).symm.trans (by decide +kernel)
private theorem w104At042Chunk12 : wChunk 1 42 12 = true := (Fast.chunk_eq 1 42 12).symm.trans (by decide +kernel)
private theorem w104At042 : (wTest 1) 42 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 42) = true
  simp only [List.all_cons,List.all_nil,w104At042Chunk00,w104At042Chunk01,w104At042Chunk02,w104At042Chunk03,w104At042Chunk04,w104At042Chunk05,w104At042Chunk06,w104At042Chunk07,w104At042Chunk08,w104At042Chunk09,w104At042Chunk10,w104At042Chunk11,w104At042Chunk12,Bool.and_self]
private theorem w104At043Chunk00 : wChunk 1 43 0 = true := (Fast.chunk_eq 1 43 0).symm.trans (by decide +kernel)
private theorem w104At043Chunk01 : wChunk 1 43 1 = true := (Fast.chunk_eq 1 43 1).symm.trans (by decide +kernel)
private theorem w104At043Chunk02 : wChunk 1 43 2 = true := (Fast.chunk_eq 1 43 2).symm.trans (by decide +kernel)
private theorem w104At043Chunk03 : wChunk 1 43 3 = true := (Fast.chunk_eq 1 43 3).symm.trans (by decide +kernel)
private theorem w104At043Chunk04 : wChunk 1 43 4 = true := (Fast.chunk_eq 1 43 4).symm.trans (by decide +kernel)
private theorem w104At043Chunk05 : wChunk 1 43 5 = true := (Fast.chunk_eq 1 43 5).symm.trans (by decide +kernel)
private theorem w104At043Chunk06 : wChunk 1 43 6 = true := (Fast.chunk_eq 1 43 6).symm.trans (by decide +kernel)
private theorem w104At043Chunk07 : wChunk 1 43 7 = true := (Fast.chunk_eq 1 43 7).symm.trans (by decide +kernel)
private theorem w104At043Chunk08 : wChunk 1 43 8 = true := (Fast.chunk_eq 1 43 8).symm.trans (by decide +kernel)
private theorem w104At043Chunk09 : wChunk 1 43 9 = true := (Fast.chunk_eq 1 43 9).symm.trans (by decide +kernel)
private theorem w104At043Chunk10 : wChunk 1 43 10 = true := (Fast.chunk_eq 1 43 10).symm.trans (by decide +kernel)
private theorem w104At043Chunk11 : wChunk 1 43 11 = true := (Fast.chunk_eq 1 43 11).symm.trans (by decide +kernel)
private theorem w104At043Chunk12 : wChunk 1 43 12 = true := (Fast.chunk_eq 1 43 12).symm.trans (by decide +kernel)
private theorem w104At043 : (wTest 1) 43 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 43) = true
  simp only [List.all_cons,List.all_nil,w104At043Chunk00,w104At043Chunk01,w104At043Chunk02,w104At043Chunk03,w104At043Chunk04,w104At043Chunk05,w104At043Chunk06,w104At043Chunk07,w104At043Chunk08,w104At043Chunk09,w104At043Chunk10,w104At043Chunk11,w104At043Chunk12,Bool.and_self]
private theorem w104At044Chunk00 : wChunk 1 44 0 = true := (Fast.chunk_eq 1 44 0).symm.trans (by decide +kernel)
private theorem w104At044Chunk01 : wChunk 1 44 1 = true := (Fast.chunk_eq 1 44 1).symm.trans (by decide +kernel)
private theorem w104At044Chunk02 : wChunk 1 44 2 = true := (Fast.chunk_eq 1 44 2).symm.trans (by decide +kernel)
private theorem w104At044Chunk03 : wChunk 1 44 3 = true := (Fast.chunk_eq 1 44 3).symm.trans (by decide +kernel)
private theorem w104At044Chunk04 : wChunk 1 44 4 = true := (Fast.chunk_eq 1 44 4).symm.trans (by decide +kernel)
private theorem w104At044Chunk05 : wChunk 1 44 5 = true := (Fast.chunk_eq 1 44 5).symm.trans (by decide +kernel)
private theorem w104At044Chunk06 : wChunk 1 44 6 = true := (Fast.chunk_eq 1 44 6).symm.trans (by decide +kernel)
private theorem w104At044Chunk07 : wChunk 1 44 7 = true := (Fast.chunk_eq 1 44 7).symm.trans (by decide +kernel)
private theorem w104At044Chunk08 : wChunk 1 44 8 = true := (Fast.chunk_eq 1 44 8).symm.trans (by decide +kernel)
private theorem w104At044Chunk09 : wChunk 1 44 9 = true := (Fast.chunk_eq 1 44 9).symm.trans (by decide +kernel)
private theorem w104At044Chunk10 : wChunk 1 44 10 = true := (Fast.chunk_eq 1 44 10).symm.trans (by decide +kernel)
private theorem w104At044Chunk11 : wChunk 1 44 11 = true := (Fast.chunk_eq 1 44 11).symm.trans (by decide +kernel)
private theorem w104At044Chunk12 : wChunk 1 44 12 = true := (Fast.chunk_eq 1 44 12).symm.trans (by decide +kernel)
private theorem w104At044 : (wTest 1) 44 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 1 44) = true
  simp only [List.all_cons,List.all_nil,w104At044Chunk00,w104At044Chunk01,w104At044Chunk02,w104At044Chunk03,w104At044Chunk04,w104At044Chunk05,w104At044Chunk06,w104At044Chunk07,w104At044Chunk08,w104At044Chunk09,w104At044Chunk10,w104At044Chunk11,w104At044Chunk12,Bool.and_self]
theorem w104Pass : w104Ids.all (wTest 1) = true := by
  simp only [w104Ids,List.all_cons,List.all_nil,w104At036,w104At037,w104At038,w104At039,w104At040,w104At041,w104At042,w104At043,w104At044,Bool.and_self]

end Frankl.Certificate.Data
