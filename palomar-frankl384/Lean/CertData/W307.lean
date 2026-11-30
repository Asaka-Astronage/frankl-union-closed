module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w307Ids : List ℕ := [63,64,65,66,67,68,69,70,71]
private theorem w307At063Chunk00 : wChunk 3 63 0 = true := (Fast.chunk_eq 3 63 0).symm.trans (by decide +kernel)
private theorem w307At063Chunk01 : wChunk 3 63 1 = true := (Fast.chunk_eq 3 63 1).symm.trans (by decide +kernel)
private theorem w307At063Chunk02 : wChunk 3 63 2 = true := (Fast.chunk_eq 3 63 2).symm.trans (by decide +kernel)
private theorem w307At063Chunk03 : wChunk 3 63 3 = true := (Fast.chunk_eq 3 63 3).symm.trans (by decide +kernel)
private theorem w307At063Chunk04 : wChunk 3 63 4 = true := (Fast.chunk_eq 3 63 4).symm.trans (by decide +kernel)
private theorem w307At063Chunk05 : wChunk 3 63 5 = true := (Fast.chunk_eq 3 63 5).symm.trans (by decide +kernel)
private theorem w307At063Chunk06 : wChunk 3 63 6 = true := (Fast.chunk_eq 3 63 6).symm.trans (by decide +kernel)
private theorem w307At063Chunk07 : wChunk 3 63 7 = true := (Fast.chunk_eq 3 63 7).symm.trans (by decide +kernel)
private theorem w307At063Chunk08 : wChunk 3 63 8 = true := (Fast.chunk_eq 3 63 8).symm.trans (by decide +kernel)
private theorem w307At063Chunk09 : wChunk 3 63 9 = true := (Fast.chunk_eq 3 63 9).symm.trans (by decide +kernel)
private theorem w307At063 : (wTest 3) 63 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 63) = true
  simp only [List.all_cons,List.all_nil,w307At063Chunk00,w307At063Chunk01,w307At063Chunk02,w307At063Chunk03,w307At063Chunk04,w307At063Chunk05,w307At063Chunk06,w307At063Chunk07,w307At063Chunk08,w307At063Chunk09,Bool.and_self]
private theorem w307At064Chunk00 : wChunk 3 64 0 = true := (Fast.chunk_eq 3 64 0).symm.trans (by decide +kernel)
private theorem w307At064Chunk01 : wChunk 3 64 1 = true := (Fast.chunk_eq 3 64 1).symm.trans (by decide +kernel)
private theorem w307At064Chunk02 : wChunk 3 64 2 = true := (Fast.chunk_eq 3 64 2).symm.trans (by decide +kernel)
private theorem w307At064Chunk03 : wChunk 3 64 3 = true := (Fast.chunk_eq 3 64 3).symm.trans (by decide +kernel)
private theorem w307At064Chunk04 : wChunk 3 64 4 = true := (Fast.chunk_eq 3 64 4).symm.trans (by decide +kernel)
private theorem w307At064Chunk05 : wChunk 3 64 5 = true := (Fast.chunk_eq 3 64 5).symm.trans (by decide +kernel)
private theorem w307At064Chunk06 : wChunk 3 64 6 = true := (Fast.chunk_eq 3 64 6).symm.trans (by decide +kernel)
private theorem w307At064Chunk07 : wChunk 3 64 7 = true := (Fast.chunk_eq 3 64 7).symm.trans (by decide +kernel)
private theorem w307At064Chunk08 : wChunk 3 64 8 = true := (Fast.chunk_eq 3 64 8).symm.trans (by decide +kernel)
private theorem w307At064Chunk09 : wChunk 3 64 9 = true := (Fast.chunk_eq 3 64 9).symm.trans (by decide +kernel)
private theorem w307At064 : (wTest 3) 64 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 64) = true
  simp only [List.all_cons,List.all_nil,w307At064Chunk00,w307At064Chunk01,w307At064Chunk02,w307At064Chunk03,w307At064Chunk04,w307At064Chunk05,w307At064Chunk06,w307At064Chunk07,w307At064Chunk08,w307At064Chunk09,Bool.and_self]
private theorem w307At065Chunk00 : wChunk 3 65 0 = true := (Fast.chunk_eq 3 65 0).symm.trans (by decide +kernel)
private theorem w307At065Chunk01 : wChunk 3 65 1 = true := (Fast.chunk_eq 3 65 1).symm.trans (by decide +kernel)
private theorem w307At065Chunk02 : wChunk 3 65 2 = true := (Fast.chunk_eq 3 65 2).symm.trans (by decide +kernel)
private theorem w307At065Chunk03 : wChunk 3 65 3 = true := (Fast.chunk_eq 3 65 3).symm.trans (by decide +kernel)
private theorem w307At065Chunk04 : wChunk 3 65 4 = true := (Fast.chunk_eq 3 65 4).symm.trans (by decide +kernel)
private theorem w307At065Chunk05 : wChunk 3 65 5 = true := (Fast.chunk_eq 3 65 5).symm.trans (by decide +kernel)
private theorem w307At065Chunk06 : wChunk 3 65 6 = true := (Fast.chunk_eq 3 65 6).symm.trans (by decide +kernel)
private theorem w307At065Chunk07 : wChunk 3 65 7 = true := (Fast.chunk_eq 3 65 7).symm.trans (by decide +kernel)
private theorem w307At065Chunk08 : wChunk 3 65 8 = true := (Fast.chunk_eq 3 65 8).symm.trans (by decide +kernel)
private theorem w307At065Chunk09 : wChunk 3 65 9 = true := (Fast.chunk_eq 3 65 9).symm.trans (by decide +kernel)
private theorem w307At065 : (wTest 3) 65 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 65) = true
  simp only [List.all_cons,List.all_nil,w307At065Chunk00,w307At065Chunk01,w307At065Chunk02,w307At065Chunk03,w307At065Chunk04,w307At065Chunk05,w307At065Chunk06,w307At065Chunk07,w307At065Chunk08,w307At065Chunk09,Bool.and_self]
private theorem w307At066Chunk00 : wChunk 3 66 0 = true := (Fast.chunk_eq 3 66 0).symm.trans (by decide +kernel)
private theorem w307At066Chunk01 : wChunk 3 66 1 = true := (Fast.chunk_eq 3 66 1).symm.trans (by decide +kernel)
private theorem w307At066Chunk02 : wChunk 3 66 2 = true := (Fast.chunk_eq 3 66 2).symm.trans (by decide +kernel)
private theorem w307At066Chunk03 : wChunk 3 66 3 = true := (Fast.chunk_eq 3 66 3).symm.trans (by decide +kernel)
private theorem w307At066Chunk04 : wChunk 3 66 4 = true := (Fast.chunk_eq 3 66 4).symm.trans (by decide +kernel)
private theorem w307At066Chunk05 : wChunk 3 66 5 = true := (Fast.chunk_eq 3 66 5).symm.trans (by decide +kernel)
private theorem w307At066Chunk06 : wChunk 3 66 6 = true := (Fast.chunk_eq 3 66 6).symm.trans (by decide +kernel)
private theorem w307At066Chunk07 : wChunk 3 66 7 = true := (Fast.chunk_eq 3 66 7).symm.trans (by decide +kernel)
private theorem w307At066Chunk08 : wChunk 3 66 8 = true := (Fast.chunk_eq 3 66 8).symm.trans (by decide +kernel)
private theorem w307At066Chunk09 : wChunk 3 66 9 = true := (Fast.chunk_eq 3 66 9).symm.trans (by decide +kernel)
private theorem w307At066 : (wTest 3) 66 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 66) = true
  simp only [List.all_cons,List.all_nil,w307At066Chunk00,w307At066Chunk01,w307At066Chunk02,w307At066Chunk03,w307At066Chunk04,w307At066Chunk05,w307At066Chunk06,w307At066Chunk07,w307At066Chunk08,w307At066Chunk09,Bool.and_self]
private theorem w307At067Chunk00 : wChunk 3 67 0 = true := (Fast.chunk_eq 3 67 0).symm.trans (by decide +kernel)
private theorem w307At067Chunk01 : wChunk 3 67 1 = true := (Fast.chunk_eq 3 67 1).symm.trans (by decide +kernel)
private theorem w307At067Chunk02 : wChunk 3 67 2 = true := (Fast.chunk_eq 3 67 2).symm.trans (by decide +kernel)
private theorem w307At067Chunk03 : wChunk 3 67 3 = true := (Fast.chunk_eq 3 67 3).symm.trans (by decide +kernel)
private theorem w307At067Chunk04 : wChunk 3 67 4 = true := (Fast.chunk_eq 3 67 4).symm.trans (by decide +kernel)
private theorem w307At067Chunk05 : wChunk 3 67 5 = true := (Fast.chunk_eq 3 67 5).symm.trans (by decide +kernel)
private theorem w307At067Chunk06 : wChunk 3 67 6 = true := (Fast.chunk_eq 3 67 6).symm.trans (by decide +kernel)
private theorem w307At067Chunk07 : wChunk 3 67 7 = true := (Fast.chunk_eq 3 67 7).symm.trans (by decide +kernel)
private theorem w307At067Chunk08 : wChunk 3 67 8 = true := (Fast.chunk_eq 3 67 8).symm.trans (by decide +kernel)
private theorem w307At067Chunk09 : wChunk 3 67 9 = true := (Fast.chunk_eq 3 67 9).symm.trans (by decide +kernel)
private theorem w307At067 : (wTest 3) 67 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 67) = true
  simp only [List.all_cons,List.all_nil,w307At067Chunk00,w307At067Chunk01,w307At067Chunk02,w307At067Chunk03,w307At067Chunk04,w307At067Chunk05,w307At067Chunk06,w307At067Chunk07,w307At067Chunk08,w307At067Chunk09,Bool.and_self]
private theorem w307At068Chunk00 : wChunk 3 68 0 = true := (Fast.chunk_eq 3 68 0).symm.trans (by decide +kernel)
private theorem w307At068Chunk01 : wChunk 3 68 1 = true := (Fast.chunk_eq 3 68 1).symm.trans (by decide +kernel)
private theorem w307At068Chunk02 : wChunk 3 68 2 = true := (Fast.chunk_eq 3 68 2).symm.trans (by decide +kernel)
private theorem w307At068Chunk03 : wChunk 3 68 3 = true := (Fast.chunk_eq 3 68 3).symm.trans (by decide +kernel)
private theorem w307At068Chunk04 : wChunk 3 68 4 = true := (Fast.chunk_eq 3 68 4).symm.trans (by decide +kernel)
private theorem w307At068Chunk05 : wChunk 3 68 5 = true := (Fast.chunk_eq 3 68 5).symm.trans (by decide +kernel)
private theorem w307At068Chunk06 : wChunk 3 68 6 = true := (Fast.chunk_eq 3 68 6).symm.trans (by decide +kernel)
private theorem w307At068Chunk07 : wChunk 3 68 7 = true := (Fast.chunk_eq 3 68 7).symm.trans (by decide +kernel)
private theorem w307At068Chunk08 : wChunk 3 68 8 = true := (Fast.chunk_eq 3 68 8).symm.trans (by decide +kernel)
private theorem w307At068Chunk09 : wChunk 3 68 9 = true := (Fast.chunk_eq 3 68 9).symm.trans (by decide +kernel)
private theorem w307At068 : (wTest 3) 68 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 68) = true
  simp only [List.all_cons,List.all_nil,w307At068Chunk00,w307At068Chunk01,w307At068Chunk02,w307At068Chunk03,w307At068Chunk04,w307At068Chunk05,w307At068Chunk06,w307At068Chunk07,w307At068Chunk08,w307At068Chunk09,Bool.and_self]
private theorem w307At069Chunk00 : wChunk 3 69 0 = true := (Fast.chunk_eq 3 69 0).symm.trans (by decide +kernel)
private theorem w307At069Chunk01 : wChunk 3 69 1 = true := (Fast.chunk_eq 3 69 1).symm.trans (by decide +kernel)
private theorem w307At069Chunk02 : wChunk 3 69 2 = true := (Fast.chunk_eq 3 69 2).symm.trans (by decide +kernel)
private theorem w307At069Chunk03 : wChunk 3 69 3 = true := (Fast.chunk_eq 3 69 3).symm.trans (by decide +kernel)
private theorem w307At069Chunk04 : wChunk 3 69 4 = true := (Fast.chunk_eq 3 69 4).symm.trans (by decide +kernel)
private theorem w307At069Chunk05 : wChunk 3 69 5 = true := (Fast.chunk_eq 3 69 5).symm.trans (by decide +kernel)
private theorem w307At069Chunk06 : wChunk 3 69 6 = true := (Fast.chunk_eq 3 69 6).symm.trans (by decide +kernel)
private theorem w307At069Chunk07 : wChunk 3 69 7 = true := (Fast.chunk_eq 3 69 7).symm.trans (by decide +kernel)
private theorem w307At069Chunk08 : wChunk 3 69 8 = true := (Fast.chunk_eq 3 69 8).symm.trans (by decide +kernel)
private theorem w307At069 : (wTest 3) 69 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 3 69) = true
  simp only [List.all_cons,List.all_nil,w307At069Chunk00,w307At069Chunk01,w307At069Chunk02,w307At069Chunk03,w307At069Chunk04,w307At069Chunk05,w307At069Chunk06,w307At069Chunk07,w307At069Chunk08,Bool.and_self]
private theorem w307At070Chunk00 : wChunk 3 70 0 = true := (Fast.chunk_eq 3 70 0).symm.trans (by decide +kernel)
private theorem w307At070Chunk01 : wChunk 3 70 1 = true := (Fast.chunk_eq 3 70 1).symm.trans (by decide +kernel)
private theorem w307At070Chunk02 : wChunk 3 70 2 = true := (Fast.chunk_eq 3 70 2).symm.trans (by decide +kernel)
private theorem w307At070Chunk03 : wChunk 3 70 3 = true := (Fast.chunk_eq 3 70 3).symm.trans (by decide +kernel)
private theorem w307At070Chunk04 : wChunk 3 70 4 = true := (Fast.chunk_eq 3 70 4).symm.trans (by decide +kernel)
private theorem w307At070Chunk05 : wChunk 3 70 5 = true := (Fast.chunk_eq 3 70 5).symm.trans (by decide +kernel)
private theorem w307At070Chunk06 : wChunk 3 70 6 = true := (Fast.chunk_eq 3 70 6).symm.trans (by decide +kernel)
private theorem w307At070Chunk07 : wChunk 3 70 7 = true := (Fast.chunk_eq 3 70 7).symm.trans (by decide +kernel)
private theorem w307At070Chunk08 : wChunk 3 70 8 = true := (Fast.chunk_eq 3 70 8).symm.trans (by decide +kernel)
private theorem w307At070 : (wTest 3) 70 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 3 70) = true
  simp only [List.all_cons,List.all_nil,w307At070Chunk00,w307At070Chunk01,w307At070Chunk02,w307At070Chunk03,w307At070Chunk04,w307At070Chunk05,w307At070Chunk06,w307At070Chunk07,w307At070Chunk08,Bool.and_self]
private theorem w307At071Chunk00 : wChunk 3 71 0 = true := (Fast.chunk_eq 3 71 0).symm.trans (by decide +kernel)
private theorem w307At071Chunk01 : wChunk 3 71 1 = true := (Fast.chunk_eq 3 71 1).symm.trans (by decide +kernel)
private theorem w307At071Chunk02 : wChunk 3 71 2 = true := (Fast.chunk_eq 3 71 2).symm.trans (by decide +kernel)
private theorem w307At071Chunk03 : wChunk 3 71 3 = true := (Fast.chunk_eq 3 71 3).symm.trans (by decide +kernel)
private theorem w307At071Chunk04 : wChunk 3 71 4 = true := (Fast.chunk_eq 3 71 4).symm.trans (by decide +kernel)
private theorem w307At071Chunk05 : wChunk 3 71 5 = true := (Fast.chunk_eq 3 71 5).symm.trans (by decide +kernel)
private theorem w307At071Chunk06 : wChunk 3 71 6 = true := (Fast.chunk_eq 3 71 6).symm.trans (by decide +kernel)
private theorem w307At071Chunk07 : wChunk 3 71 7 = true := (Fast.chunk_eq 3 71 7).symm.trans (by decide +kernel)
private theorem w307At071Chunk08 : wChunk 3 71 8 = true := (Fast.chunk_eq 3 71 8).symm.trans (by decide +kernel)
private theorem w307At071 : (wTest 3) 71 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 3 71) = true
  simp only [List.all_cons,List.all_nil,w307At071Chunk00,w307At071Chunk01,w307At071Chunk02,w307At071Chunk03,w307At071Chunk04,w307At071Chunk05,w307At071Chunk06,w307At071Chunk07,w307At071Chunk08,Bool.and_self]
theorem w307Pass : w307Ids.all (wTest 3) = true := by
  simp only [w307Ids,List.all_cons,List.all_nil,w307At063,w307At064,w307At065,w307At066,w307At067,w307At068,w307At069,w307At070,w307At071,Bool.and_self]

end Frankl.Certificate.Data
