module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w107Ids : List ℕ := [63,64,65,66,67,68,69,70,71]
private theorem w107At063Chunk00 : wChunk 1 63 0 = true := (Fast.chunk_eq 1 63 0).symm.trans (by decide +kernel)
private theorem w107At063Chunk01 : wChunk 1 63 1 = true := (Fast.chunk_eq 1 63 1).symm.trans (by decide +kernel)
private theorem w107At063Chunk02 : wChunk 1 63 2 = true := (Fast.chunk_eq 1 63 2).symm.trans (by decide +kernel)
private theorem w107At063Chunk03 : wChunk 1 63 3 = true := (Fast.chunk_eq 1 63 3).symm.trans (by decide +kernel)
private theorem w107At063Chunk04 : wChunk 1 63 4 = true := (Fast.chunk_eq 1 63 4).symm.trans (by decide +kernel)
private theorem w107At063Chunk05 : wChunk 1 63 5 = true := (Fast.chunk_eq 1 63 5).symm.trans (by decide +kernel)
private theorem w107At063Chunk06 : wChunk 1 63 6 = true := (Fast.chunk_eq 1 63 6).symm.trans (by decide +kernel)
private theorem w107At063Chunk07 : wChunk 1 63 7 = true := (Fast.chunk_eq 1 63 7).symm.trans (by decide +kernel)
private theorem w107At063Chunk08 : wChunk 1 63 8 = true := (Fast.chunk_eq 1 63 8).symm.trans (by decide +kernel)
private theorem w107At063Chunk09 : wChunk 1 63 9 = true := (Fast.chunk_eq 1 63 9).symm.trans (by decide +kernel)
private theorem w107At063 : (wTest 1) 63 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 63) = true
  simp only [List.all_cons,List.all_nil,w107At063Chunk00,w107At063Chunk01,w107At063Chunk02,w107At063Chunk03,w107At063Chunk04,w107At063Chunk05,w107At063Chunk06,w107At063Chunk07,w107At063Chunk08,w107At063Chunk09,Bool.and_self]
private theorem w107At064Chunk00 : wChunk 1 64 0 = true := (Fast.chunk_eq 1 64 0).symm.trans (by decide +kernel)
private theorem w107At064Chunk01 : wChunk 1 64 1 = true := (Fast.chunk_eq 1 64 1).symm.trans (by decide +kernel)
private theorem w107At064Chunk02 : wChunk 1 64 2 = true := (Fast.chunk_eq 1 64 2).symm.trans (by decide +kernel)
private theorem w107At064Chunk03 : wChunk 1 64 3 = true := (Fast.chunk_eq 1 64 3).symm.trans (by decide +kernel)
private theorem w107At064Chunk04 : wChunk 1 64 4 = true := (Fast.chunk_eq 1 64 4).symm.trans (by decide +kernel)
private theorem w107At064Chunk05 : wChunk 1 64 5 = true := (Fast.chunk_eq 1 64 5).symm.trans (by decide +kernel)
private theorem w107At064Chunk06 : wChunk 1 64 6 = true := (Fast.chunk_eq 1 64 6).symm.trans (by decide +kernel)
private theorem w107At064Chunk07 : wChunk 1 64 7 = true := (Fast.chunk_eq 1 64 7).symm.trans (by decide +kernel)
private theorem w107At064Chunk08 : wChunk 1 64 8 = true := (Fast.chunk_eq 1 64 8).symm.trans (by decide +kernel)
private theorem w107At064Chunk09 : wChunk 1 64 9 = true := (Fast.chunk_eq 1 64 9).symm.trans (by decide +kernel)
private theorem w107At064 : (wTest 1) 64 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 64) = true
  simp only [List.all_cons,List.all_nil,w107At064Chunk00,w107At064Chunk01,w107At064Chunk02,w107At064Chunk03,w107At064Chunk04,w107At064Chunk05,w107At064Chunk06,w107At064Chunk07,w107At064Chunk08,w107At064Chunk09,Bool.and_self]
private theorem w107At065Chunk00 : wChunk 1 65 0 = true := (Fast.chunk_eq 1 65 0).symm.trans (by decide +kernel)
private theorem w107At065Chunk01 : wChunk 1 65 1 = true := (Fast.chunk_eq 1 65 1).symm.trans (by decide +kernel)
private theorem w107At065Chunk02 : wChunk 1 65 2 = true := (Fast.chunk_eq 1 65 2).symm.trans (by decide +kernel)
private theorem w107At065Chunk03 : wChunk 1 65 3 = true := (Fast.chunk_eq 1 65 3).symm.trans (by decide +kernel)
private theorem w107At065Chunk04 : wChunk 1 65 4 = true := (Fast.chunk_eq 1 65 4).symm.trans (by decide +kernel)
private theorem w107At065Chunk05 : wChunk 1 65 5 = true := (Fast.chunk_eq 1 65 5).symm.trans (by decide +kernel)
private theorem w107At065Chunk06 : wChunk 1 65 6 = true := (Fast.chunk_eq 1 65 6).symm.trans (by decide +kernel)
private theorem w107At065Chunk07 : wChunk 1 65 7 = true := (Fast.chunk_eq 1 65 7).symm.trans (by decide +kernel)
private theorem w107At065Chunk08 : wChunk 1 65 8 = true := (Fast.chunk_eq 1 65 8).symm.trans (by decide +kernel)
private theorem w107At065Chunk09 : wChunk 1 65 9 = true := (Fast.chunk_eq 1 65 9).symm.trans (by decide +kernel)
private theorem w107At065 : (wTest 1) 65 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 65) = true
  simp only [List.all_cons,List.all_nil,w107At065Chunk00,w107At065Chunk01,w107At065Chunk02,w107At065Chunk03,w107At065Chunk04,w107At065Chunk05,w107At065Chunk06,w107At065Chunk07,w107At065Chunk08,w107At065Chunk09,Bool.and_self]
private theorem w107At066Chunk00 : wChunk 1 66 0 = true := (Fast.chunk_eq 1 66 0).symm.trans (by decide +kernel)
private theorem w107At066Chunk01 : wChunk 1 66 1 = true := (Fast.chunk_eq 1 66 1).symm.trans (by decide +kernel)
private theorem w107At066Chunk02 : wChunk 1 66 2 = true := (Fast.chunk_eq 1 66 2).symm.trans (by decide +kernel)
private theorem w107At066Chunk03 : wChunk 1 66 3 = true := (Fast.chunk_eq 1 66 3).symm.trans (by decide +kernel)
private theorem w107At066Chunk04 : wChunk 1 66 4 = true := (Fast.chunk_eq 1 66 4).symm.trans (by decide +kernel)
private theorem w107At066Chunk05 : wChunk 1 66 5 = true := (Fast.chunk_eq 1 66 5).symm.trans (by decide +kernel)
private theorem w107At066Chunk06 : wChunk 1 66 6 = true := (Fast.chunk_eq 1 66 6).symm.trans (by decide +kernel)
private theorem w107At066Chunk07 : wChunk 1 66 7 = true := (Fast.chunk_eq 1 66 7).symm.trans (by decide +kernel)
private theorem w107At066Chunk08 : wChunk 1 66 8 = true := (Fast.chunk_eq 1 66 8).symm.trans (by decide +kernel)
private theorem w107At066Chunk09 : wChunk 1 66 9 = true := (Fast.chunk_eq 1 66 9).symm.trans (by decide +kernel)
private theorem w107At066 : (wTest 1) 66 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 66) = true
  simp only [List.all_cons,List.all_nil,w107At066Chunk00,w107At066Chunk01,w107At066Chunk02,w107At066Chunk03,w107At066Chunk04,w107At066Chunk05,w107At066Chunk06,w107At066Chunk07,w107At066Chunk08,w107At066Chunk09,Bool.and_self]
private theorem w107At067Chunk00 : wChunk 1 67 0 = true := (Fast.chunk_eq 1 67 0).symm.trans (by decide +kernel)
private theorem w107At067Chunk01 : wChunk 1 67 1 = true := (Fast.chunk_eq 1 67 1).symm.trans (by decide +kernel)
private theorem w107At067Chunk02 : wChunk 1 67 2 = true := (Fast.chunk_eq 1 67 2).symm.trans (by decide +kernel)
private theorem w107At067Chunk03 : wChunk 1 67 3 = true := (Fast.chunk_eq 1 67 3).symm.trans (by decide +kernel)
private theorem w107At067Chunk04 : wChunk 1 67 4 = true := (Fast.chunk_eq 1 67 4).symm.trans (by decide +kernel)
private theorem w107At067Chunk05 : wChunk 1 67 5 = true := (Fast.chunk_eq 1 67 5).symm.trans (by decide +kernel)
private theorem w107At067Chunk06 : wChunk 1 67 6 = true := (Fast.chunk_eq 1 67 6).symm.trans (by decide +kernel)
private theorem w107At067Chunk07 : wChunk 1 67 7 = true := (Fast.chunk_eq 1 67 7).symm.trans (by decide +kernel)
private theorem w107At067Chunk08 : wChunk 1 67 8 = true := (Fast.chunk_eq 1 67 8).symm.trans (by decide +kernel)
private theorem w107At067Chunk09 : wChunk 1 67 9 = true := (Fast.chunk_eq 1 67 9).symm.trans (by decide +kernel)
private theorem w107At067 : (wTest 1) 67 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 67) = true
  simp only [List.all_cons,List.all_nil,w107At067Chunk00,w107At067Chunk01,w107At067Chunk02,w107At067Chunk03,w107At067Chunk04,w107At067Chunk05,w107At067Chunk06,w107At067Chunk07,w107At067Chunk08,w107At067Chunk09,Bool.and_self]
private theorem w107At068Chunk00 : wChunk 1 68 0 = true := (Fast.chunk_eq 1 68 0).symm.trans (by decide +kernel)
private theorem w107At068Chunk01 : wChunk 1 68 1 = true := (Fast.chunk_eq 1 68 1).symm.trans (by decide +kernel)
private theorem w107At068Chunk02 : wChunk 1 68 2 = true := (Fast.chunk_eq 1 68 2).symm.trans (by decide +kernel)
private theorem w107At068Chunk03 : wChunk 1 68 3 = true := (Fast.chunk_eq 1 68 3).symm.trans (by decide +kernel)
private theorem w107At068Chunk04 : wChunk 1 68 4 = true := (Fast.chunk_eq 1 68 4).symm.trans (by decide +kernel)
private theorem w107At068Chunk05 : wChunk 1 68 5 = true := (Fast.chunk_eq 1 68 5).symm.trans (by decide +kernel)
private theorem w107At068Chunk06 : wChunk 1 68 6 = true := (Fast.chunk_eq 1 68 6).symm.trans (by decide +kernel)
private theorem w107At068Chunk07 : wChunk 1 68 7 = true := (Fast.chunk_eq 1 68 7).symm.trans (by decide +kernel)
private theorem w107At068Chunk08 : wChunk 1 68 8 = true := (Fast.chunk_eq 1 68 8).symm.trans (by decide +kernel)
private theorem w107At068Chunk09 : wChunk 1 68 9 = true := (Fast.chunk_eq 1 68 9).symm.trans (by decide +kernel)
private theorem w107At068 : (wTest 1) 68 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 68) = true
  simp only [List.all_cons,List.all_nil,w107At068Chunk00,w107At068Chunk01,w107At068Chunk02,w107At068Chunk03,w107At068Chunk04,w107At068Chunk05,w107At068Chunk06,w107At068Chunk07,w107At068Chunk08,w107At068Chunk09,Bool.and_self]
private theorem w107At069Chunk00 : wChunk 1 69 0 = true := (Fast.chunk_eq 1 69 0).symm.trans (by decide +kernel)
private theorem w107At069Chunk01 : wChunk 1 69 1 = true := (Fast.chunk_eq 1 69 1).symm.trans (by decide +kernel)
private theorem w107At069Chunk02 : wChunk 1 69 2 = true := (Fast.chunk_eq 1 69 2).symm.trans (by decide +kernel)
private theorem w107At069Chunk03 : wChunk 1 69 3 = true := (Fast.chunk_eq 1 69 3).symm.trans (by decide +kernel)
private theorem w107At069Chunk04 : wChunk 1 69 4 = true := (Fast.chunk_eq 1 69 4).symm.trans (by decide +kernel)
private theorem w107At069Chunk05 : wChunk 1 69 5 = true := (Fast.chunk_eq 1 69 5).symm.trans (by decide +kernel)
private theorem w107At069Chunk06 : wChunk 1 69 6 = true := (Fast.chunk_eq 1 69 6).symm.trans (by decide +kernel)
private theorem w107At069Chunk07 : wChunk 1 69 7 = true := (Fast.chunk_eq 1 69 7).symm.trans (by decide +kernel)
private theorem w107At069Chunk08 : wChunk 1 69 8 = true := (Fast.chunk_eq 1 69 8).symm.trans (by decide +kernel)
private theorem w107At069 : (wTest 1) 69 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 69) = true
  simp only [List.all_cons,List.all_nil,w107At069Chunk00,w107At069Chunk01,w107At069Chunk02,w107At069Chunk03,w107At069Chunk04,w107At069Chunk05,w107At069Chunk06,w107At069Chunk07,w107At069Chunk08,Bool.and_self]
private theorem w107At070Chunk00 : wChunk 1 70 0 = true := (Fast.chunk_eq 1 70 0).symm.trans (by decide +kernel)
private theorem w107At070Chunk01 : wChunk 1 70 1 = true := (Fast.chunk_eq 1 70 1).symm.trans (by decide +kernel)
private theorem w107At070Chunk02 : wChunk 1 70 2 = true := (Fast.chunk_eq 1 70 2).symm.trans (by decide +kernel)
private theorem w107At070Chunk03 : wChunk 1 70 3 = true := (Fast.chunk_eq 1 70 3).symm.trans (by decide +kernel)
private theorem w107At070Chunk04 : wChunk 1 70 4 = true := (Fast.chunk_eq 1 70 4).symm.trans (by decide +kernel)
private theorem w107At070Chunk05 : wChunk 1 70 5 = true := (Fast.chunk_eq 1 70 5).symm.trans (by decide +kernel)
private theorem w107At070Chunk06 : wChunk 1 70 6 = true := (Fast.chunk_eq 1 70 6).symm.trans (by decide +kernel)
private theorem w107At070Chunk07 : wChunk 1 70 7 = true := (Fast.chunk_eq 1 70 7).symm.trans (by decide +kernel)
private theorem w107At070Chunk08 : wChunk 1 70 8 = true := (Fast.chunk_eq 1 70 8).symm.trans (by decide +kernel)
private theorem w107At070 : (wTest 1) 70 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 70) = true
  simp only [List.all_cons,List.all_nil,w107At070Chunk00,w107At070Chunk01,w107At070Chunk02,w107At070Chunk03,w107At070Chunk04,w107At070Chunk05,w107At070Chunk06,w107At070Chunk07,w107At070Chunk08,Bool.and_self]
private theorem w107At071Chunk00 : wChunk 1 71 0 = true := (Fast.chunk_eq 1 71 0).symm.trans (by decide +kernel)
private theorem w107At071Chunk01 : wChunk 1 71 1 = true := (Fast.chunk_eq 1 71 1).symm.trans (by decide +kernel)
private theorem w107At071Chunk02 : wChunk 1 71 2 = true := (Fast.chunk_eq 1 71 2).symm.trans (by decide +kernel)
private theorem w107At071Chunk03 : wChunk 1 71 3 = true := (Fast.chunk_eq 1 71 3).symm.trans (by decide +kernel)
private theorem w107At071Chunk04 : wChunk 1 71 4 = true := (Fast.chunk_eq 1 71 4).symm.trans (by decide +kernel)
private theorem w107At071Chunk05 : wChunk 1 71 5 = true := (Fast.chunk_eq 1 71 5).symm.trans (by decide +kernel)
private theorem w107At071Chunk06 : wChunk 1 71 6 = true := (Fast.chunk_eq 1 71 6).symm.trans (by decide +kernel)
private theorem w107At071Chunk07 : wChunk 1 71 7 = true := (Fast.chunk_eq 1 71 7).symm.trans (by decide +kernel)
private theorem w107At071Chunk08 : wChunk 1 71 8 = true := (Fast.chunk_eq 1 71 8).symm.trans (by decide +kernel)
private theorem w107At071 : (wTest 1) 71 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 1 71) = true
  simp only [List.all_cons,List.all_nil,w107At071Chunk00,w107At071Chunk01,w107At071Chunk02,w107At071Chunk03,w107At071Chunk04,w107At071Chunk05,w107At071Chunk06,w107At071Chunk07,w107At071Chunk08,Bool.and_self]
theorem w107Pass : w107Ids.all (wTest 1) = true := by
  simp only [w107Ids,List.all_cons,List.all_nil,w107At063,w107At064,w107At065,w107At066,w107At067,w107At068,w107At069,w107At070,w107At071,Bool.and_self]

end Frankl.Certificate.Data
