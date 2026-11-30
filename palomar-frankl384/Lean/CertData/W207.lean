module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w207Ids : List ℕ := [63,64,65,66,67,68,69,70,71]
private theorem w207At063Chunk00 : wChunk 2 63 0 = true := (Fast.chunk_eq 2 63 0).symm.trans (by decide +kernel)
private theorem w207At063Chunk01 : wChunk 2 63 1 = true := (Fast.chunk_eq 2 63 1).symm.trans (by decide +kernel)
private theorem w207At063Chunk02 : wChunk 2 63 2 = true := (Fast.chunk_eq 2 63 2).symm.trans (by decide +kernel)
private theorem w207At063Chunk03 : wChunk 2 63 3 = true := (Fast.chunk_eq 2 63 3).symm.trans (by decide +kernel)
private theorem w207At063Chunk04 : wChunk 2 63 4 = true := (Fast.chunk_eq 2 63 4).symm.trans (by decide +kernel)
private theorem w207At063Chunk05 : wChunk 2 63 5 = true := (Fast.chunk_eq 2 63 5).symm.trans (by decide +kernel)
private theorem w207At063Chunk06 : wChunk 2 63 6 = true := (Fast.chunk_eq 2 63 6).symm.trans (by decide +kernel)
private theorem w207At063Chunk07 : wChunk 2 63 7 = true := (Fast.chunk_eq 2 63 7).symm.trans (by decide +kernel)
private theorem w207At063Chunk08 : wChunk 2 63 8 = true := (Fast.chunk_eq 2 63 8).symm.trans (by decide +kernel)
private theorem w207At063Chunk09 : wChunk 2 63 9 = true := (Fast.chunk_eq 2 63 9).symm.trans (by decide +kernel)
private theorem w207At063 : (wTest 2) 63 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 63) = true
  simp only [List.all_cons,List.all_nil,w207At063Chunk00,w207At063Chunk01,w207At063Chunk02,w207At063Chunk03,w207At063Chunk04,w207At063Chunk05,w207At063Chunk06,w207At063Chunk07,w207At063Chunk08,w207At063Chunk09,Bool.and_self]
private theorem w207At064Chunk00 : wChunk 2 64 0 = true := (Fast.chunk_eq 2 64 0).symm.trans (by decide +kernel)
private theorem w207At064Chunk01 : wChunk 2 64 1 = true := (Fast.chunk_eq 2 64 1).symm.trans (by decide +kernel)
private theorem w207At064Chunk02 : wChunk 2 64 2 = true := (Fast.chunk_eq 2 64 2).symm.trans (by decide +kernel)
private theorem w207At064Chunk03 : wChunk 2 64 3 = true := (Fast.chunk_eq 2 64 3).symm.trans (by decide +kernel)
private theorem w207At064Chunk04 : wChunk 2 64 4 = true := (Fast.chunk_eq 2 64 4).symm.trans (by decide +kernel)
private theorem w207At064Chunk05 : wChunk 2 64 5 = true := (Fast.chunk_eq 2 64 5).symm.trans (by decide +kernel)
private theorem w207At064Chunk06 : wChunk 2 64 6 = true := (Fast.chunk_eq 2 64 6).symm.trans (by decide +kernel)
private theorem w207At064Chunk07 : wChunk 2 64 7 = true := (Fast.chunk_eq 2 64 7).symm.trans (by decide +kernel)
private theorem w207At064Chunk08 : wChunk 2 64 8 = true := (Fast.chunk_eq 2 64 8).symm.trans (by decide +kernel)
private theorem w207At064Chunk09 : wChunk 2 64 9 = true := (Fast.chunk_eq 2 64 9).symm.trans (by decide +kernel)
private theorem w207At064 : (wTest 2) 64 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 64) = true
  simp only [List.all_cons,List.all_nil,w207At064Chunk00,w207At064Chunk01,w207At064Chunk02,w207At064Chunk03,w207At064Chunk04,w207At064Chunk05,w207At064Chunk06,w207At064Chunk07,w207At064Chunk08,w207At064Chunk09,Bool.and_self]
private theorem w207At065Chunk00 : wChunk 2 65 0 = true := (Fast.chunk_eq 2 65 0).symm.trans (by decide +kernel)
private theorem w207At065Chunk01 : wChunk 2 65 1 = true := (Fast.chunk_eq 2 65 1).symm.trans (by decide +kernel)
private theorem w207At065Chunk02 : wChunk 2 65 2 = true := (Fast.chunk_eq 2 65 2).symm.trans (by decide +kernel)
private theorem w207At065Chunk03 : wChunk 2 65 3 = true := (Fast.chunk_eq 2 65 3).symm.trans (by decide +kernel)
private theorem w207At065Chunk04 : wChunk 2 65 4 = true := (Fast.chunk_eq 2 65 4).symm.trans (by decide +kernel)
private theorem w207At065Chunk05 : wChunk 2 65 5 = true := (Fast.chunk_eq 2 65 5).symm.trans (by decide +kernel)
private theorem w207At065Chunk06 : wChunk 2 65 6 = true := (Fast.chunk_eq 2 65 6).symm.trans (by decide +kernel)
private theorem w207At065Chunk07 : wChunk 2 65 7 = true := (Fast.chunk_eq 2 65 7).symm.trans (by decide +kernel)
private theorem w207At065Chunk08 : wChunk 2 65 8 = true := (Fast.chunk_eq 2 65 8).symm.trans (by decide +kernel)
private theorem w207At065Chunk09 : wChunk 2 65 9 = true := (Fast.chunk_eq 2 65 9).symm.trans (by decide +kernel)
private theorem w207At065 : (wTest 2) 65 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 65) = true
  simp only [List.all_cons,List.all_nil,w207At065Chunk00,w207At065Chunk01,w207At065Chunk02,w207At065Chunk03,w207At065Chunk04,w207At065Chunk05,w207At065Chunk06,w207At065Chunk07,w207At065Chunk08,w207At065Chunk09,Bool.and_self]
private theorem w207At066Chunk00 : wChunk 2 66 0 = true := (Fast.chunk_eq 2 66 0).symm.trans (by decide +kernel)
private theorem w207At066Chunk01 : wChunk 2 66 1 = true := (Fast.chunk_eq 2 66 1).symm.trans (by decide +kernel)
private theorem w207At066Chunk02 : wChunk 2 66 2 = true := (Fast.chunk_eq 2 66 2).symm.trans (by decide +kernel)
private theorem w207At066Chunk03 : wChunk 2 66 3 = true := (Fast.chunk_eq 2 66 3).symm.trans (by decide +kernel)
private theorem w207At066Chunk04 : wChunk 2 66 4 = true := (Fast.chunk_eq 2 66 4).symm.trans (by decide +kernel)
private theorem w207At066Chunk05 : wChunk 2 66 5 = true := (Fast.chunk_eq 2 66 5).symm.trans (by decide +kernel)
private theorem w207At066Chunk06 : wChunk 2 66 6 = true := (Fast.chunk_eq 2 66 6).symm.trans (by decide +kernel)
private theorem w207At066Chunk07 : wChunk 2 66 7 = true := (Fast.chunk_eq 2 66 7).symm.trans (by decide +kernel)
private theorem w207At066Chunk08 : wChunk 2 66 8 = true := (Fast.chunk_eq 2 66 8).symm.trans (by decide +kernel)
private theorem w207At066Chunk09 : wChunk 2 66 9 = true := (Fast.chunk_eq 2 66 9).symm.trans (by decide +kernel)
private theorem w207At066 : (wTest 2) 66 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 66) = true
  simp only [List.all_cons,List.all_nil,w207At066Chunk00,w207At066Chunk01,w207At066Chunk02,w207At066Chunk03,w207At066Chunk04,w207At066Chunk05,w207At066Chunk06,w207At066Chunk07,w207At066Chunk08,w207At066Chunk09,Bool.and_self]
private theorem w207At067Chunk00 : wChunk 2 67 0 = true := (Fast.chunk_eq 2 67 0).symm.trans (by decide +kernel)
private theorem w207At067Chunk01 : wChunk 2 67 1 = true := (Fast.chunk_eq 2 67 1).symm.trans (by decide +kernel)
private theorem w207At067Chunk02 : wChunk 2 67 2 = true := (Fast.chunk_eq 2 67 2).symm.trans (by decide +kernel)
private theorem w207At067Chunk03 : wChunk 2 67 3 = true := (Fast.chunk_eq 2 67 3).symm.trans (by decide +kernel)
private theorem w207At067Chunk04 : wChunk 2 67 4 = true := (Fast.chunk_eq 2 67 4).symm.trans (by decide +kernel)
private theorem w207At067Chunk05 : wChunk 2 67 5 = true := (Fast.chunk_eq 2 67 5).symm.trans (by decide +kernel)
private theorem w207At067Chunk06 : wChunk 2 67 6 = true := (Fast.chunk_eq 2 67 6).symm.trans (by decide +kernel)
private theorem w207At067Chunk07 : wChunk 2 67 7 = true := (Fast.chunk_eq 2 67 7).symm.trans (by decide +kernel)
private theorem w207At067Chunk08 : wChunk 2 67 8 = true := (Fast.chunk_eq 2 67 8).symm.trans (by decide +kernel)
private theorem w207At067Chunk09 : wChunk 2 67 9 = true := (Fast.chunk_eq 2 67 9).symm.trans (by decide +kernel)
private theorem w207At067 : (wTest 2) 67 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 67) = true
  simp only [List.all_cons,List.all_nil,w207At067Chunk00,w207At067Chunk01,w207At067Chunk02,w207At067Chunk03,w207At067Chunk04,w207At067Chunk05,w207At067Chunk06,w207At067Chunk07,w207At067Chunk08,w207At067Chunk09,Bool.and_self]
private theorem w207At068Chunk00 : wChunk 2 68 0 = true := (Fast.chunk_eq 2 68 0).symm.trans (by decide +kernel)
private theorem w207At068Chunk01 : wChunk 2 68 1 = true := (Fast.chunk_eq 2 68 1).symm.trans (by decide +kernel)
private theorem w207At068Chunk02 : wChunk 2 68 2 = true := (Fast.chunk_eq 2 68 2).symm.trans (by decide +kernel)
private theorem w207At068Chunk03 : wChunk 2 68 3 = true := (Fast.chunk_eq 2 68 3).symm.trans (by decide +kernel)
private theorem w207At068Chunk04 : wChunk 2 68 4 = true := (Fast.chunk_eq 2 68 4).symm.trans (by decide +kernel)
private theorem w207At068Chunk05 : wChunk 2 68 5 = true := (Fast.chunk_eq 2 68 5).symm.trans (by decide +kernel)
private theorem w207At068Chunk06 : wChunk 2 68 6 = true := (Fast.chunk_eq 2 68 6).symm.trans (by decide +kernel)
private theorem w207At068Chunk07 : wChunk 2 68 7 = true := (Fast.chunk_eq 2 68 7).symm.trans (by decide +kernel)
private theorem w207At068Chunk08 : wChunk 2 68 8 = true := (Fast.chunk_eq 2 68 8).symm.trans (by decide +kernel)
private theorem w207At068Chunk09 : wChunk 2 68 9 = true := (Fast.chunk_eq 2 68 9).symm.trans (by decide +kernel)
private theorem w207At068 : (wTest 2) 68 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 68) = true
  simp only [List.all_cons,List.all_nil,w207At068Chunk00,w207At068Chunk01,w207At068Chunk02,w207At068Chunk03,w207At068Chunk04,w207At068Chunk05,w207At068Chunk06,w207At068Chunk07,w207At068Chunk08,w207At068Chunk09,Bool.and_self]
private theorem w207At069Chunk00 : wChunk 2 69 0 = true := (Fast.chunk_eq 2 69 0).symm.trans (by decide +kernel)
private theorem w207At069Chunk01 : wChunk 2 69 1 = true := (Fast.chunk_eq 2 69 1).symm.trans (by decide +kernel)
private theorem w207At069Chunk02 : wChunk 2 69 2 = true := (Fast.chunk_eq 2 69 2).symm.trans (by decide +kernel)
private theorem w207At069Chunk03 : wChunk 2 69 3 = true := (Fast.chunk_eq 2 69 3).symm.trans (by decide +kernel)
private theorem w207At069Chunk04 : wChunk 2 69 4 = true := (Fast.chunk_eq 2 69 4).symm.trans (by decide +kernel)
private theorem w207At069Chunk05 : wChunk 2 69 5 = true := (Fast.chunk_eq 2 69 5).symm.trans (by decide +kernel)
private theorem w207At069Chunk06 : wChunk 2 69 6 = true := (Fast.chunk_eq 2 69 6).symm.trans (by decide +kernel)
private theorem w207At069Chunk07 : wChunk 2 69 7 = true := (Fast.chunk_eq 2 69 7).symm.trans (by decide +kernel)
private theorem w207At069Chunk08 : wChunk 2 69 8 = true := (Fast.chunk_eq 2 69 8).symm.trans (by decide +kernel)
private theorem w207At069 : (wTest 2) 69 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 69) = true
  simp only [List.all_cons,List.all_nil,w207At069Chunk00,w207At069Chunk01,w207At069Chunk02,w207At069Chunk03,w207At069Chunk04,w207At069Chunk05,w207At069Chunk06,w207At069Chunk07,w207At069Chunk08,Bool.and_self]
private theorem w207At070Chunk00 : wChunk 2 70 0 = true := (Fast.chunk_eq 2 70 0).symm.trans (by decide +kernel)
private theorem w207At070Chunk01 : wChunk 2 70 1 = true := (Fast.chunk_eq 2 70 1).symm.trans (by decide +kernel)
private theorem w207At070Chunk02 : wChunk 2 70 2 = true := (Fast.chunk_eq 2 70 2).symm.trans (by decide +kernel)
private theorem w207At070Chunk03 : wChunk 2 70 3 = true := (Fast.chunk_eq 2 70 3).symm.trans (by decide +kernel)
private theorem w207At070Chunk04 : wChunk 2 70 4 = true := (Fast.chunk_eq 2 70 4).symm.trans (by decide +kernel)
private theorem w207At070Chunk05 : wChunk 2 70 5 = true := (Fast.chunk_eq 2 70 5).symm.trans (by decide +kernel)
private theorem w207At070Chunk06 : wChunk 2 70 6 = true := (Fast.chunk_eq 2 70 6).symm.trans (by decide +kernel)
private theorem w207At070Chunk07 : wChunk 2 70 7 = true := (Fast.chunk_eq 2 70 7).symm.trans (by decide +kernel)
private theorem w207At070Chunk08 : wChunk 2 70 8 = true := (Fast.chunk_eq 2 70 8).symm.trans (by decide +kernel)
private theorem w207At070 : (wTest 2) 70 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 70) = true
  simp only [List.all_cons,List.all_nil,w207At070Chunk00,w207At070Chunk01,w207At070Chunk02,w207At070Chunk03,w207At070Chunk04,w207At070Chunk05,w207At070Chunk06,w207At070Chunk07,w207At070Chunk08,Bool.and_self]
private theorem w207At071Chunk00 : wChunk 2 71 0 = true := (Fast.chunk_eq 2 71 0).symm.trans (by decide +kernel)
private theorem w207At071Chunk01 : wChunk 2 71 1 = true := (Fast.chunk_eq 2 71 1).symm.trans (by decide +kernel)
private theorem w207At071Chunk02 : wChunk 2 71 2 = true := (Fast.chunk_eq 2 71 2).symm.trans (by decide +kernel)
private theorem w207At071Chunk03 : wChunk 2 71 3 = true := (Fast.chunk_eq 2 71 3).symm.trans (by decide +kernel)
private theorem w207At071Chunk04 : wChunk 2 71 4 = true := (Fast.chunk_eq 2 71 4).symm.trans (by decide +kernel)
private theorem w207At071Chunk05 : wChunk 2 71 5 = true := (Fast.chunk_eq 2 71 5).symm.trans (by decide +kernel)
private theorem w207At071Chunk06 : wChunk 2 71 6 = true := (Fast.chunk_eq 2 71 6).symm.trans (by decide +kernel)
private theorem w207At071Chunk07 : wChunk 2 71 7 = true := (Fast.chunk_eq 2 71 7).symm.trans (by decide +kernel)
private theorem w207At071Chunk08 : wChunk 2 71 8 = true := (Fast.chunk_eq 2 71 8).symm.trans (by decide +kernel)
private theorem w207At071 : (wTest 2) 71 = true := by
  change [0,1,2,3,4,5,6,7,8].all (wChunk 2 71) = true
  simp only [List.all_cons,List.all_nil,w207At071Chunk00,w207At071Chunk01,w207At071Chunk02,w207At071Chunk03,w207At071Chunk04,w207At071Chunk05,w207At071Chunk06,w207At071Chunk07,w207At071Chunk08,Bool.and_self]
theorem w207Pass : w207Ids.all (wTest 2) = true := by
  simp only [w207Ids,List.all_cons,List.all_nil,w207At063,w207At064,w207At065,w207At066,w207At067,w207At068,w207At069,w207At070,w207At071,Bool.and_self]

end Frankl.Certificate.Data
