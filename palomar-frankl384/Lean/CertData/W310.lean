module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w310Ids : List ℕ := [90,91,92,93,94,95,96,97,98]
private theorem w310At090Chunk00 : wChunk 3 90 0 = true := (Fast.chunk_eq 3 90 0).symm.trans (by decide +kernel)
private theorem w310At090Chunk01 : wChunk 3 90 1 = true := (Fast.chunk_eq 3 90 1).symm.trans (by decide +kernel)
private theorem w310At090Chunk02 : wChunk 3 90 2 = true := (Fast.chunk_eq 3 90 2).symm.trans (by decide +kernel)
private theorem w310At090Chunk03 : wChunk 3 90 3 = true := (Fast.chunk_eq 3 90 3).symm.trans (by decide +kernel)
private theorem w310At090Chunk04 : wChunk 3 90 4 = true := (Fast.chunk_eq 3 90 4).symm.trans (by decide +kernel)
private theorem w310At090Chunk05 : wChunk 3 90 5 = true := (Fast.chunk_eq 3 90 5).symm.trans (by decide +kernel)
private theorem w310At090Chunk06 : wChunk 3 90 6 = true := (Fast.chunk_eq 3 90 6).symm.trans (by decide +kernel)
private theorem w310At090 : (wTest 3) 90 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 90) = true
  simp only [List.all_cons,List.all_nil,w310At090Chunk00,w310At090Chunk01,w310At090Chunk02,w310At090Chunk03,w310At090Chunk04,w310At090Chunk05,w310At090Chunk06,Bool.and_self]
private theorem w310At091Chunk00 : wChunk 3 91 0 = true := (Fast.chunk_eq 3 91 0).symm.trans (by decide +kernel)
private theorem w310At091Chunk01 : wChunk 3 91 1 = true := (Fast.chunk_eq 3 91 1).symm.trans (by decide +kernel)
private theorem w310At091Chunk02 : wChunk 3 91 2 = true := (Fast.chunk_eq 3 91 2).symm.trans (by decide +kernel)
private theorem w310At091Chunk03 : wChunk 3 91 3 = true := (Fast.chunk_eq 3 91 3).symm.trans (by decide +kernel)
private theorem w310At091Chunk04 : wChunk 3 91 4 = true := (Fast.chunk_eq 3 91 4).symm.trans (by decide +kernel)
private theorem w310At091Chunk05 : wChunk 3 91 5 = true := (Fast.chunk_eq 3 91 5).symm.trans (by decide +kernel)
private theorem w310At091Chunk06 : wChunk 3 91 6 = true := (Fast.chunk_eq 3 91 6).symm.trans (by decide +kernel)
private theorem w310At091 : (wTest 3) 91 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 91) = true
  simp only [List.all_cons,List.all_nil,w310At091Chunk00,w310At091Chunk01,w310At091Chunk02,w310At091Chunk03,w310At091Chunk04,w310At091Chunk05,w310At091Chunk06,Bool.and_self]
private theorem w310At092Chunk00 : wChunk 3 92 0 = true := (Fast.chunk_eq 3 92 0).symm.trans (by decide +kernel)
private theorem w310At092Chunk01 : wChunk 3 92 1 = true := (Fast.chunk_eq 3 92 1).symm.trans (by decide +kernel)
private theorem w310At092Chunk02 : wChunk 3 92 2 = true := (Fast.chunk_eq 3 92 2).symm.trans (by decide +kernel)
private theorem w310At092Chunk03 : wChunk 3 92 3 = true := (Fast.chunk_eq 3 92 3).symm.trans (by decide +kernel)
private theorem w310At092Chunk04 : wChunk 3 92 4 = true := (Fast.chunk_eq 3 92 4).symm.trans (by decide +kernel)
private theorem w310At092Chunk05 : wChunk 3 92 5 = true := (Fast.chunk_eq 3 92 5).symm.trans (by decide +kernel)
private theorem w310At092Chunk06 : wChunk 3 92 6 = true := (Fast.chunk_eq 3 92 6).symm.trans (by decide +kernel)
private theorem w310At092 : (wTest 3) 92 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 3 92) = true
  simp only [List.all_cons,List.all_nil,w310At092Chunk00,w310At092Chunk01,w310At092Chunk02,w310At092Chunk03,w310At092Chunk04,w310At092Chunk05,w310At092Chunk06,Bool.and_self]
private theorem w310At093Chunk00 : wChunk 3 93 0 = true := (Fast.chunk_eq 3 93 0).symm.trans (by decide +kernel)
private theorem w310At093Chunk01 : wChunk 3 93 1 = true := (Fast.chunk_eq 3 93 1).symm.trans (by decide +kernel)
private theorem w310At093Chunk02 : wChunk 3 93 2 = true := (Fast.chunk_eq 3 93 2).symm.trans (by decide +kernel)
private theorem w310At093Chunk03 : wChunk 3 93 3 = true := (Fast.chunk_eq 3 93 3).symm.trans (by decide +kernel)
private theorem w310At093Chunk04 : wChunk 3 93 4 = true := (Fast.chunk_eq 3 93 4).symm.trans (by decide +kernel)
private theorem w310At093Chunk05 : wChunk 3 93 5 = true := (Fast.chunk_eq 3 93 5).symm.trans (by decide +kernel)
private theorem w310At093 : (wTest 3) 93 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 93) = true
  simp only [List.all_cons,List.all_nil,w310At093Chunk00,w310At093Chunk01,w310At093Chunk02,w310At093Chunk03,w310At093Chunk04,w310At093Chunk05,Bool.and_self]
private theorem w310At094Chunk00 : wChunk 3 94 0 = true := (Fast.chunk_eq 3 94 0).symm.trans (by decide +kernel)
private theorem w310At094Chunk01 : wChunk 3 94 1 = true := (Fast.chunk_eq 3 94 1).symm.trans (by decide +kernel)
private theorem w310At094Chunk02 : wChunk 3 94 2 = true := (Fast.chunk_eq 3 94 2).symm.trans (by decide +kernel)
private theorem w310At094Chunk03 : wChunk 3 94 3 = true := (Fast.chunk_eq 3 94 3).symm.trans (by decide +kernel)
private theorem w310At094Chunk04 : wChunk 3 94 4 = true := (Fast.chunk_eq 3 94 4).symm.trans (by decide +kernel)
private theorem w310At094Chunk05 : wChunk 3 94 5 = true := (Fast.chunk_eq 3 94 5).symm.trans (by decide +kernel)
private theorem w310At094 : (wTest 3) 94 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 94) = true
  simp only [List.all_cons,List.all_nil,w310At094Chunk00,w310At094Chunk01,w310At094Chunk02,w310At094Chunk03,w310At094Chunk04,w310At094Chunk05,Bool.and_self]
private theorem w310At095Chunk00 : wChunk 3 95 0 = true := (Fast.chunk_eq 3 95 0).symm.trans (by decide +kernel)
private theorem w310At095Chunk01 : wChunk 3 95 1 = true := (Fast.chunk_eq 3 95 1).symm.trans (by decide +kernel)
private theorem w310At095Chunk02 : wChunk 3 95 2 = true := (Fast.chunk_eq 3 95 2).symm.trans (by decide +kernel)
private theorem w310At095Chunk03 : wChunk 3 95 3 = true := (Fast.chunk_eq 3 95 3).symm.trans (by decide +kernel)
private theorem w310At095Chunk04 : wChunk 3 95 4 = true := (Fast.chunk_eq 3 95 4).symm.trans (by decide +kernel)
private theorem w310At095Chunk05 : wChunk 3 95 5 = true := (Fast.chunk_eq 3 95 5).symm.trans (by decide +kernel)
private theorem w310At095 : (wTest 3) 95 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 95) = true
  simp only [List.all_cons,List.all_nil,w310At095Chunk00,w310At095Chunk01,w310At095Chunk02,w310At095Chunk03,w310At095Chunk04,w310At095Chunk05,Bool.and_self]
private theorem w310At096Chunk00 : wChunk 3 96 0 = true := (Fast.chunk_eq 3 96 0).symm.trans (by decide +kernel)
private theorem w310At096Chunk01 : wChunk 3 96 1 = true := (Fast.chunk_eq 3 96 1).symm.trans (by decide +kernel)
private theorem w310At096Chunk02 : wChunk 3 96 2 = true := (Fast.chunk_eq 3 96 2).symm.trans (by decide +kernel)
private theorem w310At096Chunk03 : wChunk 3 96 3 = true := (Fast.chunk_eq 3 96 3).symm.trans (by decide +kernel)
private theorem w310At096Chunk04 : wChunk 3 96 4 = true := (Fast.chunk_eq 3 96 4).symm.trans (by decide +kernel)
private theorem w310At096Chunk05 : wChunk 3 96 5 = true := (Fast.chunk_eq 3 96 5).symm.trans (by decide +kernel)
private theorem w310At096 : (wTest 3) 96 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 96) = true
  simp only [List.all_cons,List.all_nil,w310At096Chunk00,w310At096Chunk01,w310At096Chunk02,w310At096Chunk03,w310At096Chunk04,w310At096Chunk05,Bool.and_self]
private theorem w310At097Chunk00 : wChunk 3 97 0 = true := (Fast.chunk_eq 3 97 0).symm.trans (by decide +kernel)
private theorem w310At097Chunk01 : wChunk 3 97 1 = true := (Fast.chunk_eq 3 97 1).symm.trans (by decide +kernel)
private theorem w310At097Chunk02 : wChunk 3 97 2 = true := (Fast.chunk_eq 3 97 2).symm.trans (by decide +kernel)
private theorem w310At097Chunk03 : wChunk 3 97 3 = true := (Fast.chunk_eq 3 97 3).symm.trans (by decide +kernel)
private theorem w310At097Chunk04 : wChunk 3 97 4 = true := (Fast.chunk_eq 3 97 4).symm.trans (by decide +kernel)
private theorem w310At097Chunk05 : wChunk 3 97 5 = true := (Fast.chunk_eq 3 97 5).symm.trans (by decide +kernel)
private theorem w310At097 : (wTest 3) 97 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 97) = true
  simp only [List.all_cons,List.all_nil,w310At097Chunk00,w310At097Chunk01,w310At097Chunk02,w310At097Chunk03,w310At097Chunk04,w310At097Chunk05,Bool.and_self]
private theorem w310At098Chunk00 : wChunk 3 98 0 = true := (Fast.chunk_eq 3 98 0).symm.trans (by decide +kernel)
private theorem w310At098Chunk01 : wChunk 3 98 1 = true := (Fast.chunk_eq 3 98 1).symm.trans (by decide +kernel)
private theorem w310At098Chunk02 : wChunk 3 98 2 = true := (Fast.chunk_eq 3 98 2).symm.trans (by decide +kernel)
private theorem w310At098Chunk03 : wChunk 3 98 3 = true := (Fast.chunk_eq 3 98 3).symm.trans (by decide +kernel)
private theorem w310At098Chunk04 : wChunk 3 98 4 = true := (Fast.chunk_eq 3 98 4).symm.trans (by decide +kernel)
private theorem w310At098Chunk05 : wChunk 3 98 5 = true := (Fast.chunk_eq 3 98 5).symm.trans (by decide +kernel)
private theorem w310At098 : (wTest 3) 98 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 98) = true
  simp only [List.all_cons,List.all_nil,w310At098Chunk00,w310At098Chunk01,w310At098Chunk02,w310At098Chunk03,w310At098Chunk04,w310At098Chunk05,Bool.and_self]
theorem w310Pass : w310Ids.all (wTest 3) = true := by
  simp only [w310Ids,List.all_cons,List.all_nil,w310At090,w310At091,w310At092,w310At093,w310At094,w310At095,w310At096,w310At097,w310At098,Bool.and_self]

end Frankl.Certificate.Data
