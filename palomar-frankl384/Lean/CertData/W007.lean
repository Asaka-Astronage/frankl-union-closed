module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w007Ids : List ℕ := [63,64,65,66,67,68,69,70,71]
private theorem w007At063Chunk00 : wChunk 0 63 0 = true := (Fast.chunk_eq 0 63 0).symm.trans (by decide +kernel)
private theorem w007At063Chunk01 : wChunk 0 63 1 = true := (Fast.chunk_eq 0 63 1).symm.trans (by decide +kernel)
private theorem w007At063Chunk02 : wChunk 0 63 2 = true := (Fast.chunk_eq 0 63 2).symm.trans (by decide +kernel)
private theorem w007At063Chunk03 : wChunk 0 63 3 = true := (Fast.chunk_eq 0 63 3).symm.trans (by decide +kernel)
private theorem w007At063Chunk04 : wChunk 0 63 4 = true := (Fast.chunk_eq 0 63 4).symm.trans (by decide +kernel)
private theorem w007At063Chunk05 : wChunk 0 63 5 = true := (Fast.chunk_eq 0 63 5).symm.trans (by decide +kernel)
private theorem w007At063Chunk06 : wChunk 0 63 6 = true := (Fast.chunk_eq 0 63 6).symm.trans (by decide +kernel)
private theorem w007At063Chunk07 : wChunk 0 63 7 = true := (Fast.chunk_eq 0 63 7).symm.trans (by decide +kernel)
private theorem w007At063Chunk08 : wChunk 0 63 8 = true := (Fast.chunk_eq 0 63 8).symm.trans (by decide +kernel)
private theorem w007At063Chunk09 : wChunk 0 63 9 = true := (Fast.chunk_eq 0 63 9).symm.trans (by decide +kernel)
private theorem w007At063 : (wTest 0) 63 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 63) = true
  simp only [List.all_cons,List.all_nil,w007At063Chunk00,w007At063Chunk01,w007At063Chunk02,w007At063Chunk03,w007At063Chunk04,w007At063Chunk05,w007At063Chunk06,w007At063Chunk07,w007At063Chunk08,w007At063Chunk09,Bool.and_self]
private theorem w007At064Chunk00 : wChunk 0 64 0 = true := (Fast.chunk_eq 0 64 0).symm.trans (by decide +kernel)
private theorem w007At064Chunk01 : wChunk 0 64 1 = true := (Fast.chunk_eq 0 64 1).symm.trans (by decide +kernel)
private theorem w007At064Chunk02 : wChunk 0 64 2 = true := (Fast.chunk_eq 0 64 2).symm.trans (by decide +kernel)
private theorem w007At064Chunk03 : wChunk 0 64 3 = true := (Fast.chunk_eq 0 64 3).symm.trans (by decide +kernel)
private theorem w007At064Chunk04 : wChunk 0 64 4 = true := (Fast.chunk_eq 0 64 4).symm.trans (by decide +kernel)
private theorem w007At064Chunk05 : wChunk 0 64 5 = true := (Fast.chunk_eq 0 64 5).symm.trans (by decide +kernel)
private theorem w007At064Chunk06 : wChunk 0 64 6 = true := (Fast.chunk_eq 0 64 6).symm.trans (by decide +kernel)
private theorem w007At064Chunk07 : wChunk 0 64 7 = true := (Fast.chunk_eq 0 64 7).symm.trans (by decide +kernel)
private theorem w007At064Chunk08 : wChunk 0 64 8 = true := (Fast.chunk_eq 0 64 8).symm.trans (by decide +kernel)
private theorem w007At064Chunk09 : wChunk 0 64 9 = true := (Fast.chunk_eq 0 64 9).symm.trans (by decide +kernel)
private theorem w007At064 : (wTest 0) 64 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 64) = true
  simp only [List.all_cons,List.all_nil,w007At064Chunk00,w007At064Chunk01,w007At064Chunk02,w007At064Chunk03,w007At064Chunk04,w007At064Chunk05,w007At064Chunk06,w007At064Chunk07,w007At064Chunk08,w007At064Chunk09,Bool.and_self]
private theorem w007At065Chunk00 : wChunk 0 65 0 = true := (Fast.chunk_eq 0 65 0).symm.trans (by decide +kernel)
private theorem w007At065Chunk01 : wChunk 0 65 1 = true := (Fast.chunk_eq 0 65 1).symm.trans (by decide +kernel)
private theorem w007At065Chunk02 : wChunk 0 65 2 = true := (Fast.chunk_eq 0 65 2).symm.trans (by decide +kernel)
private theorem w007At065Chunk03 : wChunk 0 65 3 = true := (Fast.chunk_eq 0 65 3).symm.trans (by decide +kernel)
private theorem w007At065Chunk04 : wChunk 0 65 4 = true := (Fast.chunk_eq 0 65 4).symm.trans (by decide +kernel)
private theorem w007At065Chunk05 : wChunk 0 65 5 = true := (Fast.chunk_eq 0 65 5).symm.trans (by decide +kernel)
private theorem w007At065Chunk06 : wChunk 0 65 6 = true := (Fast.chunk_eq 0 65 6).symm.trans (by decide +kernel)
private theorem w007At065Chunk07 : wChunk 0 65 7 = true := (Fast.chunk_eq 0 65 7).symm.trans (by decide +kernel)
private theorem w007At065Chunk08 : wChunk 0 65 8 = true := (Fast.chunk_eq 0 65 8).symm.trans (by decide +kernel)
private theorem w007At065Chunk09 : wChunk 0 65 9 = true := (Fast.chunk_eq 0 65 9).symm.trans (by decide +kernel)
private theorem w007At065 : (wTest 0) 65 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 65) = true
  simp only [List.all_cons,List.all_nil,w007At065Chunk00,w007At065Chunk01,w007At065Chunk02,w007At065Chunk03,w007At065Chunk04,w007At065Chunk05,w007At065Chunk06,w007At065Chunk07,w007At065Chunk08,w007At065Chunk09,Bool.and_self]
private theorem w007At066Chunk00 : wChunk 0 66 0 = true := (Fast.chunk_eq 0 66 0).symm.trans (by decide +kernel)
private theorem w007At066Chunk01 : wChunk 0 66 1 = true := (Fast.chunk_eq 0 66 1).symm.trans (by decide +kernel)
private theorem w007At066Chunk02 : wChunk 0 66 2 = true := (Fast.chunk_eq 0 66 2).symm.trans (by decide +kernel)
private theorem w007At066Chunk03 : wChunk 0 66 3 = true := (Fast.chunk_eq 0 66 3).symm.trans (by decide +kernel)
private theorem w007At066Chunk04 : wChunk 0 66 4 = true := (Fast.chunk_eq 0 66 4).symm.trans (by decide +kernel)
private theorem w007At066Chunk05 : wChunk 0 66 5 = true := (Fast.chunk_eq 0 66 5).symm.trans (by decide +kernel)
private theorem w007At066Chunk06 : wChunk 0 66 6 = true := (Fast.chunk_eq 0 66 6).symm.trans (by decide +kernel)
private theorem w007At066Chunk07 : wChunk 0 66 7 = true := (Fast.chunk_eq 0 66 7).symm.trans (by decide +kernel)
private theorem w007At066Chunk08 : wChunk 0 66 8 = true := (Fast.chunk_eq 0 66 8).symm.trans (by decide +kernel)
private theorem w007At066Chunk09 : wChunk 0 66 9 = true := (Fast.chunk_eq 0 66 9).symm.trans (by decide +kernel)
private theorem w007At066 : (wTest 0) 66 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 66) = true
  simp only [List.all_cons,List.all_nil,w007At066Chunk00,w007At066Chunk01,w007At066Chunk02,w007At066Chunk03,w007At066Chunk04,w007At066Chunk05,w007At066Chunk06,w007At066Chunk07,w007At066Chunk08,w007At066Chunk09,Bool.and_self]
private theorem w007At067Chunk00 : wChunk 0 67 0 = true := (Fast.chunk_eq 0 67 0).symm.trans (by decide +kernel)
private theorem w007At067Chunk01 : wChunk 0 67 1 = true := (Fast.chunk_eq 0 67 1).symm.trans (by decide +kernel)
private theorem w007At067Chunk02 : wChunk 0 67 2 = true := (Fast.chunk_eq 0 67 2).symm.trans (by decide +kernel)
private theorem w007At067Chunk03 : wChunk 0 67 3 = true := (Fast.chunk_eq 0 67 3).symm.trans (by decide +kernel)
private theorem w007At067Chunk04 : wChunk 0 67 4 = true := (Fast.chunk_eq 0 67 4).symm.trans (by decide +kernel)
private theorem w007At067Chunk05 : wChunk 0 67 5 = true := (Fast.chunk_eq 0 67 5).symm.trans (by decide +kernel)
private theorem w007At067Chunk06 : wChunk 0 67 6 = true := (Fast.chunk_eq 0 67 6).symm.trans (by decide +kernel)
private theorem w007At067Chunk07 : wChunk 0 67 7 = true := (Fast.chunk_eq 0 67 7).symm.trans (by decide +kernel)
private theorem w007At067Chunk08 : wChunk 0 67 8 = true := (Fast.chunk_eq 0 67 8).symm.trans (by decide +kernel)
private theorem w007At067Chunk09 : wChunk 0 67 9 = true := (Fast.chunk_eq 0 67 9).symm.trans (by decide +kernel)
private theorem w007At067 : (wTest 0) 67 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 67) = true
  simp only [List.all_cons,List.all_nil,w007At067Chunk00,w007At067Chunk01,w007At067Chunk02,w007At067Chunk03,w007At067Chunk04,w007At067Chunk05,w007At067Chunk06,w007At067Chunk07,w007At067Chunk08,w007At067Chunk09,Bool.and_self]
private theorem w007At068Chunk00 : wChunk 0 68 0 = true := (Fast.chunk_eq 0 68 0).symm.trans (by decide +kernel)
private theorem w007At068Chunk01 : wChunk 0 68 1 = true := (Fast.chunk_eq 0 68 1).symm.trans (by decide +kernel)
private theorem w007At068Chunk02 : wChunk 0 68 2 = true := (Fast.chunk_eq 0 68 2).symm.trans (by decide +kernel)
private theorem w007At068Chunk03 : wChunk 0 68 3 = true := (Fast.chunk_eq 0 68 3).symm.trans (by decide +kernel)
private theorem w007At068Chunk04 : wChunk 0 68 4 = true := (Fast.chunk_eq 0 68 4).symm.trans (by decide +kernel)
private theorem w007At068Chunk05 : wChunk 0 68 5 = true := (Fast.chunk_eq 0 68 5).symm.trans (by decide +kernel)
private theorem w007At068Chunk06 : wChunk 0 68 6 = true := (Fast.chunk_eq 0 68 6).symm.trans (by decide +kernel)
private theorem w007At068Chunk07 : wChunk 0 68 7 = true := (Fast.chunk_eq 0 68 7).symm.trans (by decide +kernel)
private theorem w007At068Chunk08 : wChunk 0 68 8 = true := (Fast.chunk_eq 0 68 8).symm.trans (by decide +kernel)
private theorem w007At068Chunk09 : wChunk 0 68 9 = true := (Fast.chunk_eq 0 68 9).symm.trans (by decide +kernel)
private theorem w007At068 : (wTest 0) 68 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 68) = true
  simp only [List.all_cons,List.all_nil,w007At068Chunk00,w007At068Chunk01,w007At068Chunk02,w007At068Chunk03,w007At068Chunk04,w007At068Chunk05,w007At068Chunk06,w007At068Chunk07,w007At068Chunk08,w007At068Chunk09,Bool.and_self]
private theorem w007At069Chunk00 : wChunk 0 69 0 = true := (Fast.chunk_eq 0 69 0).symm.trans (by decide +kernel)
private theorem w007At069Chunk01 : wChunk 0 69 1 = true := (Fast.chunk_eq 0 69 1).symm.trans (by decide +kernel)
private theorem w007At069Chunk02 : wChunk 0 69 2 = true := (Fast.chunk_eq 0 69 2).symm.trans (by decide +kernel)
private theorem w007At069Chunk03 : wChunk 0 69 3 = true := (Fast.chunk_eq 0 69 3).symm.trans (by decide +kernel)
private theorem w007At069Chunk04 : wChunk 0 69 4 = true := (Fast.chunk_eq 0 69 4).symm.trans (by decide +kernel)
private theorem w007At069Chunk05 : wChunk 0 69 5 = true := (Fast.chunk_eq 0 69 5).symm.trans (by decide +kernel)
private theorem w007At069Chunk06 : wChunk 0 69 6 = true := (Fast.chunk_eq 0 69 6).symm.trans (by decide +kernel)
private theorem w007At069Chunk07 : wChunk 0 69 7 = true := (Fast.chunk_eq 0 69 7).symm.trans (by decide +kernel)
private theorem w007At069Chunk08 : wChunk 0 69 8 = true := (Fast.chunk_eq 0 69 8).symm.trans (by decide +kernel)
private theorem w007At069 : (wTest 0) 69 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 69) = true
  simp only [List.all_cons,List.all_nil,w007At069Chunk00,w007At069Chunk01,w007At069Chunk02,w007At069Chunk03,w007At069Chunk04,w007At069Chunk05,w007At069Chunk06,w007At069Chunk07,w007At069Chunk08,Bool.and_self]
private theorem w007At070Chunk00 : wChunk 0 70 0 = true := (Fast.chunk_eq 0 70 0).symm.trans (by decide +kernel)
private theorem w007At070Chunk01 : wChunk 0 70 1 = true := (Fast.chunk_eq 0 70 1).symm.trans (by decide +kernel)
private theorem w007At070Chunk02 : wChunk 0 70 2 = true := (Fast.chunk_eq 0 70 2).symm.trans (by decide +kernel)
private theorem w007At070Chunk03 : wChunk 0 70 3 = true := (Fast.chunk_eq 0 70 3).symm.trans (by decide +kernel)
private theorem w007At070Chunk04 : wChunk 0 70 4 = true := (Fast.chunk_eq 0 70 4).symm.trans (by decide +kernel)
private theorem w007At070Chunk05 : wChunk 0 70 5 = true := (Fast.chunk_eq 0 70 5).symm.trans (by decide +kernel)
private theorem w007At070Chunk06 : wChunk 0 70 6 = true := (Fast.chunk_eq 0 70 6).symm.trans (by decide +kernel)
private theorem w007At070Chunk07 : wChunk 0 70 7 = true := (Fast.chunk_eq 0 70 7).symm.trans (by decide +kernel)
private theorem w007At070Chunk08 : wChunk 0 70 8 = true := (Fast.chunk_eq 0 70 8).symm.trans (by decide +kernel)
private theorem w007At070 : (wTest 0) 70 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 70) = true
  simp only [List.all_cons,List.all_nil,w007At070Chunk00,w007At070Chunk01,w007At070Chunk02,w007At070Chunk03,w007At070Chunk04,w007At070Chunk05,w007At070Chunk06,w007At070Chunk07,w007At070Chunk08,Bool.and_self]
private theorem w007At071Chunk00 : wChunk 0 71 0 = true := (Fast.chunk_eq 0 71 0).symm.trans (by decide +kernel)
private theorem w007At071Chunk01 : wChunk 0 71 1 = true := (Fast.chunk_eq 0 71 1).symm.trans (by decide +kernel)
private theorem w007At071Chunk02 : wChunk 0 71 2 = true := (Fast.chunk_eq 0 71 2).symm.trans (by decide +kernel)
private theorem w007At071Chunk03 : wChunk 0 71 3 = true := (Fast.chunk_eq 0 71 3).symm.trans (by decide +kernel)
private theorem w007At071Chunk04 : wChunk 0 71 4 = true := (Fast.chunk_eq 0 71 4).symm.trans (by decide +kernel)
private theorem w007At071Chunk05 : wChunk 0 71 5 = true := (Fast.chunk_eq 0 71 5).symm.trans (by decide +kernel)
private theorem w007At071Chunk06 : wChunk 0 71 6 = true := (Fast.chunk_eq 0 71 6).symm.trans (by decide +kernel)
private theorem w007At071Chunk07 : wChunk 0 71 7 = true := (Fast.chunk_eq 0 71 7).symm.trans (by decide +kernel)
private theorem w007At071Chunk08 : wChunk 0 71 8 = true := (Fast.chunk_eq 0 71 8).symm.trans (by decide +kernel)
private theorem w007At071 : (wTest 0) 71 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 0 71) = true
  simp only [List.all_cons,List.all_nil,w007At071Chunk00,w007At071Chunk01,w007At071Chunk02,w007At071Chunk03,w007At071Chunk04,w007At071Chunk05,w007At071Chunk06,w007At071Chunk07,w007At071Chunk08,Bool.and_self]
theorem w007Pass : w007Ids.all (wTest 0) = true := by
  simp only [w007Ids,List.all_cons,List.all_nil,w007At063,w007At064,w007At065,w007At066,w007At067,w007At068,w007At069,w007At070,w007At071,Bool.and_self]

end Frankl.Certificate.Data
