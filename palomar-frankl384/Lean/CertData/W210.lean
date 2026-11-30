module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w210Ids : List ℕ := [90,91,92,93,94,95,96,97,98]
private theorem w210At090Chunk00 : wChunk 2 90 0 = true := (Fast.chunk_eq 2 90 0).symm.trans (by decide +kernel)
private theorem w210At090Chunk01 : wChunk 2 90 1 = true := (Fast.chunk_eq 2 90 1).symm.trans (by decide +kernel)
private theorem w210At090Chunk02 : wChunk 2 90 2 = true := (Fast.chunk_eq 2 90 2).symm.trans (by decide +kernel)
private theorem w210At090Chunk03 : wChunk 2 90 3 = true := (Fast.chunk_eq 2 90 3).symm.trans (by decide +kernel)
private theorem w210At090Chunk04 : wChunk 2 90 4 = true := (Fast.chunk_eq 2 90 4).symm.trans (by decide +kernel)
private theorem w210At090Chunk05 : wChunk 2 90 5 = true := (Fast.chunk_eq 2 90 5).symm.trans (by decide +kernel)
private theorem w210At090Chunk06 : wChunk 2 90 6 = true := (Fast.chunk_eq 2 90 6).symm.trans (by decide +kernel)
private theorem w210At090 : (wTest 2) 90 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 90) = true
  simp only [List.all_cons,List.all_nil,w210At090Chunk00,w210At090Chunk01,w210At090Chunk02,w210At090Chunk03,w210At090Chunk04,w210At090Chunk05,w210At090Chunk06,Bool.and_self]
private theorem w210At091Chunk00 : wChunk 2 91 0 = true := (Fast.chunk_eq 2 91 0).symm.trans (by decide +kernel)
private theorem w210At091Chunk01 : wChunk 2 91 1 = true := (Fast.chunk_eq 2 91 1).symm.trans (by decide +kernel)
private theorem w210At091Chunk02 : wChunk 2 91 2 = true := (Fast.chunk_eq 2 91 2).symm.trans (by decide +kernel)
private theorem w210At091Chunk03 : wChunk 2 91 3 = true := (Fast.chunk_eq 2 91 3).symm.trans (by decide +kernel)
private theorem w210At091Chunk04 : wChunk 2 91 4 = true := (Fast.chunk_eq 2 91 4).symm.trans (by decide +kernel)
private theorem w210At091Chunk05 : wChunk 2 91 5 = true := (Fast.chunk_eq 2 91 5).symm.trans (by decide +kernel)
private theorem w210At091Chunk06 : wChunk 2 91 6 = true := (Fast.chunk_eq 2 91 6).symm.trans (by decide +kernel)
private theorem w210At091 : (wTest 2) 91 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 91) = true
  simp only [List.all_cons,List.all_nil,w210At091Chunk00,w210At091Chunk01,w210At091Chunk02,w210At091Chunk03,w210At091Chunk04,w210At091Chunk05,w210At091Chunk06,Bool.and_self]
private theorem w210At092Chunk00 : wChunk 2 92 0 = true := (Fast.chunk_eq 2 92 0).symm.trans (by decide +kernel)
private theorem w210At092Chunk01 : wChunk 2 92 1 = true := (Fast.chunk_eq 2 92 1).symm.trans (by decide +kernel)
private theorem w210At092Chunk02 : wChunk 2 92 2 = true := (Fast.chunk_eq 2 92 2).symm.trans (by decide +kernel)
private theorem w210At092Chunk03 : wChunk 2 92 3 = true := (Fast.chunk_eq 2 92 3).symm.trans (by decide +kernel)
private theorem w210At092Chunk04 : wChunk 2 92 4 = true := (Fast.chunk_eq 2 92 4).symm.trans (by decide +kernel)
private theorem w210At092Chunk05 : wChunk 2 92 5 = true := (Fast.chunk_eq 2 92 5).symm.trans (by decide +kernel)
private theorem w210At092Chunk06 : wChunk 2 92 6 = true := (Fast.chunk_eq 2 92 6).symm.trans (by decide +kernel)
private theorem w210At092 : (wTest 2) 92 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 2 92) = true
  simp only [List.all_cons,List.all_nil,w210At092Chunk00,w210At092Chunk01,w210At092Chunk02,w210At092Chunk03,w210At092Chunk04,w210At092Chunk05,w210At092Chunk06,Bool.and_self]
private theorem w210At093Chunk00 : wChunk 2 93 0 = true := (Fast.chunk_eq 2 93 0).symm.trans (by decide +kernel)
private theorem w210At093Chunk01 : wChunk 2 93 1 = true := (Fast.chunk_eq 2 93 1).symm.trans (by decide +kernel)
private theorem w210At093Chunk02 : wChunk 2 93 2 = true := (Fast.chunk_eq 2 93 2).symm.trans (by decide +kernel)
private theorem w210At093Chunk03 : wChunk 2 93 3 = true := (Fast.chunk_eq 2 93 3).symm.trans (by decide +kernel)
private theorem w210At093Chunk04 : wChunk 2 93 4 = true := (Fast.chunk_eq 2 93 4).symm.trans (by decide +kernel)
private theorem w210At093Chunk05 : wChunk 2 93 5 = true := (Fast.chunk_eq 2 93 5).symm.trans (by decide +kernel)
private theorem w210At093 : (wTest 2) 93 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 93) = true
  simp only [List.all_cons,List.all_nil,w210At093Chunk00,w210At093Chunk01,w210At093Chunk02,w210At093Chunk03,w210At093Chunk04,w210At093Chunk05,Bool.and_self]
private theorem w210At094Chunk00 : wChunk 2 94 0 = true := (Fast.chunk_eq 2 94 0).symm.trans (by decide +kernel)
private theorem w210At094Chunk01 : wChunk 2 94 1 = true := (Fast.chunk_eq 2 94 1).symm.trans (by decide +kernel)
private theorem w210At094Chunk02 : wChunk 2 94 2 = true := (Fast.chunk_eq 2 94 2).symm.trans (by decide +kernel)
private theorem w210At094Chunk03 : wChunk 2 94 3 = true := (Fast.chunk_eq 2 94 3).symm.trans (by decide +kernel)
private theorem w210At094Chunk04 : wChunk 2 94 4 = true := (Fast.chunk_eq 2 94 4).symm.trans (by decide +kernel)
private theorem w210At094Chunk05 : wChunk 2 94 5 = true := (Fast.chunk_eq 2 94 5).symm.trans (by decide +kernel)
private theorem w210At094 : (wTest 2) 94 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 94) = true
  simp only [List.all_cons,List.all_nil,w210At094Chunk00,w210At094Chunk01,w210At094Chunk02,w210At094Chunk03,w210At094Chunk04,w210At094Chunk05,Bool.and_self]
private theorem w210At095Chunk00 : wChunk 2 95 0 = true := (Fast.chunk_eq 2 95 0).symm.trans (by decide +kernel)
private theorem w210At095Chunk01 : wChunk 2 95 1 = true := (Fast.chunk_eq 2 95 1).symm.trans (by decide +kernel)
private theorem w210At095Chunk02 : wChunk 2 95 2 = true := (Fast.chunk_eq 2 95 2).symm.trans (by decide +kernel)
private theorem w210At095Chunk03 : wChunk 2 95 3 = true := (Fast.chunk_eq 2 95 3).symm.trans (by decide +kernel)
private theorem w210At095Chunk04 : wChunk 2 95 4 = true := (Fast.chunk_eq 2 95 4).symm.trans (by decide +kernel)
private theorem w210At095Chunk05 : wChunk 2 95 5 = true := (Fast.chunk_eq 2 95 5).symm.trans (by decide +kernel)
private theorem w210At095 : (wTest 2) 95 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 95) = true
  simp only [List.all_cons,List.all_nil,w210At095Chunk00,w210At095Chunk01,w210At095Chunk02,w210At095Chunk03,w210At095Chunk04,w210At095Chunk05,Bool.and_self]
private theorem w210At096Chunk00 : wChunk 2 96 0 = true := (Fast.chunk_eq 2 96 0).symm.trans (by decide +kernel)
private theorem w210At096Chunk01 : wChunk 2 96 1 = true := (Fast.chunk_eq 2 96 1).symm.trans (by decide +kernel)
private theorem w210At096Chunk02 : wChunk 2 96 2 = true := (Fast.chunk_eq 2 96 2).symm.trans (by decide +kernel)
private theorem w210At096Chunk03 : wChunk 2 96 3 = true := (Fast.chunk_eq 2 96 3).symm.trans (by decide +kernel)
private theorem w210At096Chunk04 : wChunk 2 96 4 = true := (Fast.chunk_eq 2 96 4).symm.trans (by decide +kernel)
private theorem w210At096Chunk05 : wChunk 2 96 5 = true := (Fast.chunk_eq 2 96 5).symm.trans (by decide +kernel)
private theorem w210At096 : (wTest 2) 96 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 96) = true
  simp only [List.all_cons,List.all_nil,w210At096Chunk00,w210At096Chunk01,w210At096Chunk02,w210At096Chunk03,w210At096Chunk04,w210At096Chunk05,Bool.and_self]
private theorem w210At097Chunk00 : wChunk 2 97 0 = true := (Fast.chunk_eq 2 97 0).symm.trans (by decide +kernel)
private theorem w210At097Chunk01 : wChunk 2 97 1 = true := (Fast.chunk_eq 2 97 1).symm.trans (by decide +kernel)
private theorem w210At097Chunk02 : wChunk 2 97 2 = true := (Fast.chunk_eq 2 97 2).symm.trans (by decide +kernel)
private theorem w210At097Chunk03 : wChunk 2 97 3 = true := (Fast.chunk_eq 2 97 3).symm.trans (by decide +kernel)
private theorem w210At097Chunk04 : wChunk 2 97 4 = true := (Fast.chunk_eq 2 97 4).symm.trans (by decide +kernel)
private theorem w210At097Chunk05 : wChunk 2 97 5 = true := (Fast.chunk_eq 2 97 5).symm.trans (by decide +kernel)
private theorem w210At097 : (wTest 2) 97 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 97) = true
  simp only [List.all_cons,List.all_nil,w210At097Chunk00,w210At097Chunk01,w210At097Chunk02,w210At097Chunk03,w210At097Chunk04,w210At097Chunk05,Bool.and_self]
private theorem w210At098Chunk00 : wChunk 2 98 0 = true := (Fast.chunk_eq 2 98 0).symm.trans (by decide +kernel)
private theorem w210At098Chunk01 : wChunk 2 98 1 = true := (Fast.chunk_eq 2 98 1).symm.trans (by decide +kernel)
private theorem w210At098Chunk02 : wChunk 2 98 2 = true := (Fast.chunk_eq 2 98 2).symm.trans (by decide +kernel)
private theorem w210At098Chunk03 : wChunk 2 98 3 = true := (Fast.chunk_eq 2 98 3).symm.trans (by decide +kernel)
private theorem w210At098Chunk04 : wChunk 2 98 4 = true := (Fast.chunk_eq 2 98 4).symm.trans (by decide +kernel)
private theorem w210At098Chunk05 : wChunk 2 98 5 = true := (Fast.chunk_eq 2 98 5).symm.trans (by decide +kernel)
private theorem w210At098 : (wTest 2) 98 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 98) = true
  simp only [List.all_cons,List.all_nil,w210At098Chunk00,w210At098Chunk01,w210At098Chunk02,w210At098Chunk03,w210At098Chunk04,w210At098Chunk05,Bool.and_self]
theorem w210Pass : w210Ids.all (wTest 2) = true := by
  simp only [w210Ids,List.all_cons,List.all_nil,w210At090,w210At091,w210At092,w210At093,w210At094,w210At095,w210At096,w210At097,w210At098,Bool.and_self]

end Frankl.Certificate.Data
