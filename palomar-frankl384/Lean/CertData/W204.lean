module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w204Ids : List ℕ := [36,37,38,39,40,41,42,43,44]
private theorem w204At036Chunk00 : wChunk 2 36 0 = true := (Fast.chunk_eq 2 36 0).symm.trans (by decide +kernel)
private theorem w204At036Chunk01 : wChunk 2 36 1 = true := (Fast.chunk_eq 2 36 1).symm.trans (by decide +kernel)
private theorem w204At036Chunk02 : wChunk 2 36 2 = true := (Fast.chunk_eq 2 36 2).symm.trans (by decide +kernel)
private theorem w204At036Chunk03 : wChunk 2 36 3 = true := (Fast.chunk_eq 2 36 3).symm.trans (by decide +kernel)
private theorem w204At036Chunk04 : wChunk 2 36 4 = true := (Fast.chunk_eq 2 36 4).symm.trans (by decide +kernel)
private theorem w204At036Chunk05 : wChunk 2 36 5 = true := (Fast.chunk_eq 2 36 5).symm.trans (by decide +kernel)
private theorem w204At036Chunk06 : wChunk 2 36 6 = true := (Fast.chunk_eq 2 36 6).symm.trans (by decide +kernel)
private theorem w204At036Chunk07 : wChunk 2 36 7 = true := (Fast.chunk_eq 2 36 7).symm.trans (by decide +kernel)
private theorem w204At036Chunk08 : wChunk 2 36 8 = true := (Fast.chunk_eq 2 36 8).symm.trans (by decide +kernel)
private theorem w204At036Chunk09 : wChunk 2 36 9 = true := (Fast.chunk_eq 2 36 9).symm.trans (by decide +kernel)
private theorem w204At036Chunk10 : wChunk 2 36 10 = true := (Fast.chunk_eq 2 36 10).symm.trans (by decide +kernel)
private theorem w204At036Chunk11 : wChunk 2 36 11 = true := (Fast.chunk_eq 2 36 11).symm.trans (by decide +kernel)
private theorem w204At036Chunk12 : wChunk 2 36 12 = true := (Fast.chunk_eq 2 36 12).symm.trans (by decide +kernel)
private theorem w204At036Chunk13 : wChunk 2 36 13 = true := (Fast.chunk_eq 2 36 13).symm.trans (by decide +kernel)
private theorem w204At036 : (wTest 2) 36 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 2 36) = true
  simp only [List.all_cons,List.all_nil,w204At036Chunk00,w204At036Chunk01,w204At036Chunk02,w204At036Chunk03,w204At036Chunk04,w204At036Chunk05,w204At036Chunk06,w204At036Chunk07,w204At036Chunk08,w204At036Chunk09,w204At036Chunk10,w204At036Chunk11,w204At036Chunk12,w204At036Chunk13,Bool.and_self]
private theorem w204At037Chunk00 : wChunk 2 37 0 = true := (Fast.chunk_eq 2 37 0).symm.trans (by decide +kernel)
private theorem w204At037Chunk01 : wChunk 2 37 1 = true := (Fast.chunk_eq 2 37 1).symm.trans (by decide +kernel)
private theorem w204At037Chunk02 : wChunk 2 37 2 = true := (Fast.chunk_eq 2 37 2).symm.trans (by decide +kernel)
private theorem w204At037Chunk03 : wChunk 2 37 3 = true := (Fast.chunk_eq 2 37 3).symm.trans (by decide +kernel)
private theorem w204At037Chunk04 : wChunk 2 37 4 = true := (Fast.chunk_eq 2 37 4).symm.trans (by decide +kernel)
private theorem w204At037Chunk05 : wChunk 2 37 5 = true := (Fast.chunk_eq 2 37 5).symm.trans (by decide +kernel)
private theorem w204At037Chunk06 : wChunk 2 37 6 = true := (Fast.chunk_eq 2 37 6).symm.trans (by decide +kernel)
private theorem w204At037Chunk07 : wChunk 2 37 7 = true := (Fast.chunk_eq 2 37 7).symm.trans (by decide +kernel)
private theorem w204At037Chunk08 : wChunk 2 37 8 = true := (Fast.chunk_eq 2 37 8).symm.trans (by decide +kernel)
private theorem w204At037Chunk09 : wChunk 2 37 9 = true := (Fast.chunk_eq 2 37 9).symm.trans (by decide +kernel)
private theorem w204At037Chunk10 : wChunk 2 37 10 = true := (Fast.chunk_eq 2 37 10).symm.trans (by decide +kernel)
private theorem w204At037Chunk11 : wChunk 2 37 11 = true := (Fast.chunk_eq 2 37 11).symm.trans (by decide +kernel)
private theorem w204At037Chunk12 : wChunk 2 37 12 = true := (Fast.chunk_eq 2 37 12).symm.trans (by decide +kernel)
private theorem w204At037 : (wTest 2) 37 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 37) = true
  simp only [List.all_cons,List.all_nil,w204At037Chunk00,w204At037Chunk01,w204At037Chunk02,w204At037Chunk03,w204At037Chunk04,w204At037Chunk05,w204At037Chunk06,w204At037Chunk07,w204At037Chunk08,w204At037Chunk09,w204At037Chunk10,w204At037Chunk11,w204At037Chunk12,Bool.and_self]
private theorem w204At038Chunk00 : wChunk 2 38 0 = true := (Fast.chunk_eq 2 38 0).symm.trans (by decide +kernel)
private theorem w204At038Chunk01 : wChunk 2 38 1 = true := (Fast.chunk_eq 2 38 1).symm.trans (by decide +kernel)
private theorem w204At038Chunk02 : wChunk 2 38 2 = true := (Fast.chunk_eq 2 38 2).symm.trans (by decide +kernel)
private theorem w204At038Chunk03 : wChunk 2 38 3 = true := (Fast.chunk_eq 2 38 3).symm.trans (by decide +kernel)
private theorem w204At038Chunk04 : wChunk 2 38 4 = true := (Fast.chunk_eq 2 38 4).symm.trans (by decide +kernel)
private theorem w204At038Chunk05 : wChunk 2 38 5 = true := (Fast.chunk_eq 2 38 5).symm.trans (by decide +kernel)
private theorem w204At038Chunk06 : wChunk 2 38 6 = true := (Fast.chunk_eq 2 38 6).symm.trans (by decide +kernel)
private theorem w204At038Chunk07 : wChunk 2 38 7 = true := (Fast.chunk_eq 2 38 7).symm.trans (by decide +kernel)
private theorem w204At038Chunk08 : wChunk 2 38 8 = true := (Fast.chunk_eq 2 38 8).symm.trans (by decide +kernel)
private theorem w204At038Chunk09 : wChunk 2 38 9 = true := (Fast.chunk_eq 2 38 9).symm.trans (by decide +kernel)
private theorem w204At038Chunk10 : wChunk 2 38 10 = true := (Fast.chunk_eq 2 38 10).symm.trans (by decide +kernel)
private theorem w204At038Chunk11 : wChunk 2 38 11 = true := (Fast.chunk_eq 2 38 11).symm.trans (by decide +kernel)
private theorem w204At038Chunk12 : wChunk 2 38 12 = true := (Fast.chunk_eq 2 38 12).symm.trans (by decide +kernel)
private theorem w204At038 : (wTest 2) 38 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 38) = true
  simp only [List.all_cons,List.all_nil,w204At038Chunk00,w204At038Chunk01,w204At038Chunk02,w204At038Chunk03,w204At038Chunk04,w204At038Chunk05,w204At038Chunk06,w204At038Chunk07,w204At038Chunk08,w204At038Chunk09,w204At038Chunk10,w204At038Chunk11,w204At038Chunk12,Bool.and_self]
private theorem w204At039Chunk00 : wChunk 2 39 0 = true := (Fast.chunk_eq 2 39 0).symm.trans (by decide +kernel)
private theorem w204At039Chunk01 : wChunk 2 39 1 = true := (Fast.chunk_eq 2 39 1).symm.trans (by decide +kernel)
private theorem w204At039Chunk02 : wChunk 2 39 2 = true := (Fast.chunk_eq 2 39 2).symm.trans (by decide +kernel)
private theorem w204At039Chunk03 : wChunk 2 39 3 = true := (Fast.chunk_eq 2 39 3).symm.trans (by decide +kernel)
private theorem w204At039Chunk04 : wChunk 2 39 4 = true := (Fast.chunk_eq 2 39 4).symm.trans (by decide +kernel)
private theorem w204At039Chunk05 : wChunk 2 39 5 = true := (Fast.chunk_eq 2 39 5).symm.trans (by decide +kernel)
private theorem w204At039Chunk06 : wChunk 2 39 6 = true := (Fast.chunk_eq 2 39 6).symm.trans (by decide +kernel)
private theorem w204At039Chunk07 : wChunk 2 39 7 = true := (Fast.chunk_eq 2 39 7).symm.trans (by decide +kernel)
private theorem w204At039Chunk08 : wChunk 2 39 8 = true := (Fast.chunk_eq 2 39 8).symm.trans (by decide +kernel)
private theorem w204At039Chunk09 : wChunk 2 39 9 = true := (Fast.chunk_eq 2 39 9).symm.trans (by decide +kernel)
private theorem w204At039Chunk10 : wChunk 2 39 10 = true := (Fast.chunk_eq 2 39 10).symm.trans (by decide +kernel)
private theorem w204At039Chunk11 : wChunk 2 39 11 = true := (Fast.chunk_eq 2 39 11).symm.trans (by decide +kernel)
private theorem w204At039Chunk12 : wChunk 2 39 12 = true := (Fast.chunk_eq 2 39 12).symm.trans (by decide +kernel)
private theorem w204At039 : (wTest 2) 39 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 39) = true
  simp only [List.all_cons,List.all_nil,w204At039Chunk00,w204At039Chunk01,w204At039Chunk02,w204At039Chunk03,w204At039Chunk04,w204At039Chunk05,w204At039Chunk06,w204At039Chunk07,w204At039Chunk08,w204At039Chunk09,w204At039Chunk10,w204At039Chunk11,w204At039Chunk12,Bool.and_self]
private theorem w204At040Chunk00 : wChunk 2 40 0 = true := (Fast.chunk_eq 2 40 0).symm.trans (by decide +kernel)
private theorem w204At040Chunk01 : wChunk 2 40 1 = true := (Fast.chunk_eq 2 40 1).symm.trans (by decide +kernel)
private theorem w204At040Chunk02 : wChunk 2 40 2 = true := (Fast.chunk_eq 2 40 2).symm.trans (by decide +kernel)
private theorem w204At040Chunk03 : wChunk 2 40 3 = true := (Fast.chunk_eq 2 40 3).symm.trans (by decide +kernel)
private theorem w204At040Chunk04 : wChunk 2 40 4 = true := (Fast.chunk_eq 2 40 4).symm.trans (by decide +kernel)
private theorem w204At040Chunk05 : wChunk 2 40 5 = true := (Fast.chunk_eq 2 40 5).symm.trans (by decide +kernel)
private theorem w204At040Chunk06 : wChunk 2 40 6 = true := (Fast.chunk_eq 2 40 6).symm.trans (by decide +kernel)
private theorem w204At040Chunk07 : wChunk 2 40 7 = true := (Fast.chunk_eq 2 40 7).symm.trans (by decide +kernel)
private theorem w204At040Chunk08 : wChunk 2 40 8 = true := (Fast.chunk_eq 2 40 8).symm.trans (by decide +kernel)
private theorem w204At040Chunk09 : wChunk 2 40 9 = true := (Fast.chunk_eq 2 40 9).symm.trans (by decide +kernel)
private theorem w204At040Chunk10 : wChunk 2 40 10 = true := (Fast.chunk_eq 2 40 10).symm.trans (by decide +kernel)
private theorem w204At040Chunk11 : wChunk 2 40 11 = true := (Fast.chunk_eq 2 40 11).symm.trans (by decide +kernel)
private theorem w204At040Chunk12 : wChunk 2 40 12 = true := (Fast.chunk_eq 2 40 12).symm.trans (by decide +kernel)
private theorem w204At040 : (wTest 2) 40 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 40) = true
  simp only [List.all_cons,List.all_nil,w204At040Chunk00,w204At040Chunk01,w204At040Chunk02,w204At040Chunk03,w204At040Chunk04,w204At040Chunk05,w204At040Chunk06,w204At040Chunk07,w204At040Chunk08,w204At040Chunk09,w204At040Chunk10,w204At040Chunk11,w204At040Chunk12,Bool.and_self]
private theorem w204At041Chunk00 : wChunk 2 41 0 = true := (Fast.chunk_eq 2 41 0).symm.trans (by decide +kernel)
private theorem w204At041Chunk01 : wChunk 2 41 1 = true := (Fast.chunk_eq 2 41 1).symm.trans (by decide +kernel)
private theorem w204At041Chunk02 : wChunk 2 41 2 = true := (Fast.chunk_eq 2 41 2).symm.trans (by decide +kernel)
private theorem w204At041Chunk03 : wChunk 2 41 3 = true := (Fast.chunk_eq 2 41 3).symm.trans (by decide +kernel)
private theorem w204At041Chunk04 : wChunk 2 41 4 = true := (Fast.chunk_eq 2 41 4).symm.trans (by decide +kernel)
private theorem w204At041Chunk05 : wChunk 2 41 5 = true := (Fast.chunk_eq 2 41 5).symm.trans (by decide +kernel)
private theorem w204At041Chunk06 : wChunk 2 41 6 = true := (Fast.chunk_eq 2 41 6).symm.trans (by decide +kernel)
private theorem w204At041Chunk07 : wChunk 2 41 7 = true := (Fast.chunk_eq 2 41 7).symm.trans (by decide +kernel)
private theorem w204At041Chunk08 : wChunk 2 41 8 = true := (Fast.chunk_eq 2 41 8).symm.trans (by decide +kernel)
private theorem w204At041Chunk09 : wChunk 2 41 9 = true := (Fast.chunk_eq 2 41 9).symm.trans (by decide +kernel)
private theorem w204At041Chunk10 : wChunk 2 41 10 = true := (Fast.chunk_eq 2 41 10).symm.trans (by decide +kernel)
private theorem w204At041Chunk11 : wChunk 2 41 11 = true := (Fast.chunk_eq 2 41 11).symm.trans (by decide +kernel)
private theorem w204At041Chunk12 : wChunk 2 41 12 = true := (Fast.chunk_eq 2 41 12).symm.trans (by decide +kernel)
private theorem w204At041 : (wTest 2) 41 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 41) = true
  simp only [List.all_cons,List.all_nil,w204At041Chunk00,w204At041Chunk01,w204At041Chunk02,w204At041Chunk03,w204At041Chunk04,w204At041Chunk05,w204At041Chunk06,w204At041Chunk07,w204At041Chunk08,w204At041Chunk09,w204At041Chunk10,w204At041Chunk11,w204At041Chunk12,Bool.and_self]
private theorem w204At042Chunk00 : wChunk 2 42 0 = true := (Fast.chunk_eq 2 42 0).symm.trans (by decide +kernel)
private theorem w204At042Chunk01 : wChunk 2 42 1 = true := (Fast.chunk_eq 2 42 1).symm.trans (by decide +kernel)
private theorem w204At042Chunk02 : wChunk 2 42 2 = true := (Fast.chunk_eq 2 42 2).symm.trans (by decide +kernel)
private theorem w204At042Chunk03 : wChunk 2 42 3 = true := (Fast.chunk_eq 2 42 3).symm.trans (by decide +kernel)
private theorem w204At042Chunk04 : wChunk 2 42 4 = true := (Fast.chunk_eq 2 42 4).symm.trans (by decide +kernel)
private theorem w204At042Chunk05 : wChunk 2 42 5 = true := (Fast.chunk_eq 2 42 5).symm.trans (by decide +kernel)
private theorem w204At042Chunk06 : wChunk 2 42 6 = true := (Fast.chunk_eq 2 42 6).symm.trans (by decide +kernel)
private theorem w204At042Chunk07 : wChunk 2 42 7 = true := (Fast.chunk_eq 2 42 7).symm.trans (by decide +kernel)
private theorem w204At042Chunk08 : wChunk 2 42 8 = true := (Fast.chunk_eq 2 42 8).symm.trans (by decide +kernel)
private theorem w204At042Chunk09 : wChunk 2 42 9 = true := (Fast.chunk_eq 2 42 9).symm.trans (by decide +kernel)
private theorem w204At042Chunk10 : wChunk 2 42 10 = true := (Fast.chunk_eq 2 42 10).symm.trans (by decide +kernel)
private theorem w204At042Chunk11 : wChunk 2 42 11 = true := (Fast.chunk_eq 2 42 11).symm.trans (by decide +kernel)
private theorem w204At042Chunk12 : wChunk 2 42 12 = true := (Fast.chunk_eq 2 42 12).symm.trans (by decide +kernel)
private theorem w204At042 : (wTest 2) 42 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 42) = true
  simp only [List.all_cons,List.all_nil,w204At042Chunk00,w204At042Chunk01,w204At042Chunk02,w204At042Chunk03,w204At042Chunk04,w204At042Chunk05,w204At042Chunk06,w204At042Chunk07,w204At042Chunk08,w204At042Chunk09,w204At042Chunk10,w204At042Chunk11,w204At042Chunk12,Bool.and_self]
private theorem w204At043Chunk00 : wChunk 2 43 0 = true := (Fast.chunk_eq 2 43 0).symm.trans (by decide +kernel)
private theorem w204At043Chunk01 : wChunk 2 43 1 = true := (Fast.chunk_eq 2 43 1).symm.trans (by decide +kernel)
private theorem w204At043Chunk02 : wChunk 2 43 2 = true := (Fast.chunk_eq 2 43 2).symm.trans (by decide +kernel)
private theorem w204At043Chunk03 : wChunk 2 43 3 = true := (Fast.chunk_eq 2 43 3).symm.trans (by decide +kernel)
private theorem w204At043Chunk04 : wChunk 2 43 4 = true := (Fast.chunk_eq 2 43 4).symm.trans (by decide +kernel)
private theorem w204At043Chunk05 : wChunk 2 43 5 = true := (Fast.chunk_eq 2 43 5).symm.trans (by decide +kernel)
private theorem w204At043Chunk06 : wChunk 2 43 6 = true := (Fast.chunk_eq 2 43 6).symm.trans (by decide +kernel)
private theorem w204At043Chunk07 : wChunk 2 43 7 = true := (Fast.chunk_eq 2 43 7).symm.trans (by decide +kernel)
private theorem w204At043Chunk08 : wChunk 2 43 8 = true := (Fast.chunk_eq 2 43 8).symm.trans (by decide +kernel)
private theorem w204At043Chunk09 : wChunk 2 43 9 = true := (Fast.chunk_eq 2 43 9).symm.trans (by decide +kernel)
private theorem w204At043Chunk10 : wChunk 2 43 10 = true := (Fast.chunk_eq 2 43 10).symm.trans (by decide +kernel)
private theorem w204At043Chunk11 : wChunk 2 43 11 = true := (Fast.chunk_eq 2 43 11).symm.trans (by decide +kernel)
private theorem w204At043Chunk12 : wChunk 2 43 12 = true := (Fast.chunk_eq 2 43 12).symm.trans (by decide +kernel)
private theorem w204At043 : (wTest 2) 43 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 43) = true
  simp only [List.all_cons,List.all_nil,w204At043Chunk00,w204At043Chunk01,w204At043Chunk02,w204At043Chunk03,w204At043Chunk04,w204At043Chunk05,w204At043Chunk06,w204At043Chunk07,w204At043Chunk08,w204At043Chunk09,w204At043Chunk10,w204At043Chunk11,w204At043Chunk12,Bool.and_self]
private theorem w204At044Chunk00 : wChunk 2 44 0 = true := (Fast.chunk_eq 2 44 0).symm.trans (by decide +kernel)
private theorem w204At044Chunk01 : wChunk 2 44 1 = true := (Fast.chunk_eq 2 44 1).symm.trans (by decide +kernel)
private theorem w204At044Chunk02 : wChunk 2 44 2 = true := (Fast.chunk_eq 2 44 2).symm.trans (by decide +kernel)
private theorem w204At044Chunk03 : wChunk 2 44 3 = true := (Fast.chunk_eq 2 44 3).symm.trans (by decide +kernel)
private theorem w204At044Chunk04 : wChunk 2 44 4 = true := (Fast.chunk_eq 2 44 4).symm.trans (by decide +kernel)
private theorem w204At044Chunk05 : wChunk 2 44 5 = true := (Fast.chunk_eq 2 44 5).symm.trans (by decide +kernel)
private theorem w204At044Chunk06 : wChunk 2 44 6 = true := (Fast.chunk_eq 2 44 6).symm.trans (by decide +kernel)
private theorem w204At044Chunk07 : wChunk 2 44 7 = true := (Fast.chunk_eq 2 44 7).symm.trans (by decide +kernel)
private theorem w204At044Chunk08 : wChunk 2 44 8 = true := (Fast.chunk_eq 2 44 8).symm.trans (by decide +kernel)
private theorem w204At044Chunk09 : wChunk 2 44 9 = true := (Fast.chunk_eq 2 44 9).symm.trans (by decide +kernel)
private theorem w204At044Chunk10 : wChunk 2 44 10 = true := (Fast.chunk_eq 2 44 10).symm.trans (by decide +kernel)
private theorem w204At044Chunk11 : wChunk 2 44 11 = true := (Fast.chunk_eq 2 44 11).symm.trans (by decide +kernel)
private theorem w204At044Chunk12 : wChunk 2 44 12 = true := (Fast.chunk_eq 2 44 12).symm.trans (by decide +kernel)
private theorem w204At044 : (wTest 2) 44 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12].all (wChunk 2 44) = true
  simp only [List.all_cons,List.all_nil,w204At044Chunk00,w204At044Chunk01,w204At044Chunk02,w204At044Chunk03,w204At044Chunk04,w204At044Chunk05,w204At044Chunk06,w204At044Chunk07,w204At044Chunk08,w204At044Chunk09,w204At044Chunk10,w204At044Chunk11,w204At044Chunk12,Bool.and_self]
theorem w204Pass : w204Ids.all (wTest 2) = true := by
  simp only [w204Ids,List.all_cons,List.all_nil,w204At036,w204At037,w204At038,w204At039,w204At040,w204At041,w204At042,w204At043,w204At044,Bool.and_self]

end Frankl.Certificate.Data
