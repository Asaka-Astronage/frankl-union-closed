module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w110Ids : List ℕ := [90,91,92,93,94,95,96,97,98]
private theorem w110At090Chunk00 : wChunk 1 90 0 = true := (Fast.chunk_eq 1 90 0).symm.trans (by decide +kernel)
private theorem w110At090Chunk01 : wChunk 1 90 1 = true := (Fast.chunk_eq 1 90 1).symm.trans (by decide +kernel)
private theorem w110At090Chunk02 : wChunk 1 90 2 = true := (Fast.chunk_eq 1 90 2).symm.trans (by decide +kernel)
private theorem w110At090Chunk03 : wChunk 1 90 3 = true := (Fast.chunk_eq 1 90 3).symm.trans (by decide +kernel)
private theorem w110At090Chunk04 : wChunk 1 90 4 = true := (Fast.chunk_eq 1 90 4).symm.trans (by decide +kernel)
private theorem w110At090Chunk05 : wChunk 1 90 5 = true := (Fast.chunk_eq 1 90 5).symm.trans (by decide +kernel)
private theorem w110At090Chunk06 : wChunk 1 90 6 = true := (Fast.chunk_eq 1 90 6).symm.trans (by decide +kernel)
private theorem w110At090 : (wTest 1) 90 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 90) = true
  simp only [List.all_cons,List.all_nil,w110At090Chunk00,w110At090Chunk01,w110At090Chunk02,w110At090Chunk03,w110At090Chunk04,w110At090Chunk05,w110At090Chunk06,Bool.and_self]
private theorem w110At091Chunk00 : wChunk 1 91 0 = true := (Fast.chunk_eq 1 91 0).symm.trans (by decide +kernel)
private theorem w110At091Chunk01 : wChunk 1 91 1 = true := (Fast.chunk_eq 1 91 1).symm.trans (by decide +kernel)
private theorem w110At091Chunk02 : wChunk 1 91 2 = true := (Fast.chunk_eq 1 91 2).symm.trans (by decide +kernel)
private theorem w110At091Chunk03 : wChunk 1 91 3 = true := (Fast.chunk_eq 1 91 3).symm.trans (by decide +kernel)
private theorem w110At091Chunk04 : wChunk 1 91 4 = true := (Fast.chunk_eq 1 91 4).symm.trans (by decide +kernel)
private theorem w110At091Chunk05 : wChunk 1 91 5 = true := (Fast.chunk_eq 1 91 5).symm.trans (by decide +kernel)
private theorem w110At091Chunk06 : wChunk 1 91 6 = true := (Fast.chunk_eq 1 91 6).symm.trans (by decide +kernel)
private theorem w110At091 : (wTest 1) 91 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 91) = true
  simp only [List.all_cons,List.all_nil,w110At091Chunk00,w110At091Chunk01,w110At091Chunk02,w110At091Chunk03,w110At091Chunk04,w110At091Chunk05,w110At091Chunk06,Bool.and_self]
private theorem w110At092Chunk00 : wChunk 1 92 0 = true := (Fast.chunk_eq 1 92 0).symm.trans (by decide +kernel)
private theorem w110At092Chunk01 : wChunk 1 92 1 = true := (Fast.chunk_eq 1 92 1).symm.trans (by decide +kernel)
private theorem w110At092Chunk02 : wChunk 1 92 2 = true := (Fast.chunk_eq 1 92 2).symm.trans (by decide +kernel)
private theorem w110At092Chunk03 : wChunk 1 92 3 = true := (Fast.chunk_eq 1 92 3).symm.trans (by decide +kernel)
private theorem w110At092Chunk04 : wChunk 1 92 4 = true := (Fast.chunk_eq 1 92 4).symm.trans (by decide +kernel)
private theorem w110At092Chunk05 : wChunk 1 92 5 = true := (Fast.chunk_eq 1 92 5).symm.trans (by decide +kernel)
private theorem w110At092Chunk06 : wChunk 1 92 6 = true := (Fast.chunk_eq 1 92 6).symm.trans (by decide +kernel)
private theorem w110At092 : (wTest 1) 92 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 1 92) = true
  simp only [List.all_cons,List.all_nil,w110At092Chunk00,w110At092Chunk01,w110At092Chunk02,w110At092Chunk03,w110At092Chunk04,w110At092Chunk05,w110At092Chunk06,Bool.and_self]
private theorem w110At093Chunk00 : wChunk 1 93 0 = true := (Fast.chunk_eq 1 93 0).symm.trans (by decide +kernel)
private theorem w110At093Chunk01 : wChunk 1 93 1 = true := (Fast.chunk_eq 1 93 1).symm.trans (by decide +kernel)
private theorem w110At093Chunk02 : wChunk 1 93 2 = true := (Fast.chunk_eq 1 93 2).symm.trans (by decide +kernel)
private theorem w110At093Chunk03 : wChunk 1 93 3 = true := (Fast.chunk_eq 1 93 3).symm.trans (by decide +kernel)
private theorem w110At093Chunk04 : wChunk 1 93 4 = true := (Fast.chunk_eq 1 93 4).symm.trans (by decide +kernel)
private theorem w110At093Chunk05 : wChunk 1 93 5 = true := (Fast.chunk_eq 1 93 5).symm.trans (by decide +kernel)
private theorem w110At093 : (wTest 1) 93 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 93) = true
  simp only [List.all_cons,List.all_nil,w110At093Chunk00,w110At093Chunk01,w110At093Chunk02,w110At093Chunk03,w110At093Chunk04,w110At093Chunk05,Bool.and_self]
private theorem w110At094Chunk00 : wChunk 1 94 0 = true := (Fast.chunk_eq 1 94 0).symm.trans (by decide +kernel)
private theorem w110At094Chunk01 : wChunk 1 94 1 = true := (Fast.chunk_eq 1 94 1).symm.trans (by decide +kernel)
private theorem w110At094Chunk02 : wChunk 1 94 2 = true := (Fast.chunk_eq 1 94 2).symm.trans (by decide +kernel)
private theorem w110At094Chunk03 : wChunk 1 94 3 = true := (Fast.chunk_eq 1 94 3).symm.trans (by decide +kernel)
private theorem w110At094Chunk04 : wChunk 1 94 4 = true := (Fast.chunk_eq 1 94 4).symm.trans (by decide +kernel)
private theorem w110At094Chunk05 : wChunk 1 94 5 = true := (Fast.chunk_eq 1 94 5).symm.trans (by decide +kernel)
private theorem w110At094 : (wTest 1) 94 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 94) = true
  simp only [List.all_cons,List.all_nil,w110At094Chunk00,w110At094Chunk01,w110At094Chunk02,w110At094Chunk03,w110At094Chunk04,w110At094Chunk05,Bool.and_self]
private theorem w110At095Chunk00 : wChunk 1 95 0 = true := (Fast.chunk_eq 1 95 0).symm.trans (by decide +kernel)
private theorem w110At095Chunk01 : wChunk 1 95 1 = true := (Fast.chunk_eq 1 95 1).symm.trans (by decide +kernel)
private theorem w110At095Chunk02 : wChunk 1 95 2 = true := (Fast.chunk_eq 1 95 2).symm.trans (by decide +kernel)
private theorem w110At095Chunk03 : wChunk 1 95 3 = true := (Fast.chunk_eq 1 95 3).symm.trans (by decide +kernel)
private theorem w110At095Chunk04 : wChunk 1 95 4 = true := (Fast.chunk_eq 1 95 4).symm.trans (by decide +kernel)
private theorem w110At095Chunk05 : wChunk 1 95 5 = true := (Fast.chunk_eq 1 95 5).symm.trans (by decide +kernel)
private theorem w110At095 : (wTest 1) 95 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 95) = true
  simp only [List.all_cons,List.all_nil,w110At095Chunk00,w110At095Chunk01,w110At095Chunk02,w110At095Chunk03,w110At095Chunk04,w110At095Chunk05,Bool.and_self]
private theorem w110At096Chunk00 : wChunk 1 96 0 = true := (Fast.chunk_eq 1 96 0).symm.trans (by decide +kernel)
private theorem w110At096Chunk01 : wChunk 1 96 1 = true := (Fast.chunk_eq 1 96 1).symm.trans (by decide +kernel)
private theorem w110At096Chunk02 : wChunk 1 96 2 = true := (Fast.chunk_eq 1 96 2).symm.trans (by decide +kernel)
private theorem w110At096Chunk03 : wChunk 1 96 3 = true := (Fast.chunk_eq 1 96 3).symm.trans (by decide +kernel)
private theorem w110At096Chunk04 : wChunk 1 96 4 = true := (Fast.chunk_eq 1 96 4).symm.trans (by decide +kernel)
private theorem w110At096Chunk05 : wChunk 1 96 5 = true := (Fast.chunk_eq 1 96 5).symm.trans (by decide +kernel)
private theorem w110At096 : (wTest 1) 96 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 96) = true
  simp only [List.all_cons,List.all_nil,w110At096Chunk00,w110At096Chunk01,w110At096Chunk02,w110At096Chunk03,w110At096Chunk04,w110At096Chunk05,Bool.and_self]
private theorem w110At097Chunk00 : wChunk 1 97 0 = true := (Fast.chunk_eq 1 97 0).symm.trans (by decide +kernel)
private theorem w110At097Chunk01 : wChunk 1 97 1 = true := (Fast.chunk_eq 1 97 1).symm.trans (by decide +kernel)
private theorem w110At097Chunk02 : wChunk 1 97 2 = true := (Fast.chunk_eq 1 97 2).symm.trans (by decide +kernel)
private theorem w110At097Chunk03 : wChunk 1 97 3 = true := (Fast.chunk_eq 1 97 3).symm.trans (by decide +kernel)
private theorem w110At097Chunk04 : wChunk 1 97 4 = true := (Fast.chunk_eq 1 97 4).symm.trans (by decide +kernel)
private theorem w110At097Chunk05 : wChunk 1 97 5 = true := (Fast.chunk_eq 1 97 5).symm.trans (by decide +kernel)
private theorem w110At097 : (wTest 1) 97 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 97) = true
  simp only [List.all_cons,List.all_nil,w110At097Chunk00,w110At097Chunk01,w110At097Chunk02,w110At097Chunk03,w110At097Chunk04,w110At097Chunk05,Bool.and_self]
private theorem w110At098Chunk00 : wChunk 1 98 0 = true := (Fast.chunk_eq 1 98 0).symm.trans (by decide +kernel)
private theorem w110At098Chunk01 : wChunk 1 98 1 = true := (Fast.chunk_eq 1 98 1).symm.trans (by decide +kernel)
private theorem w110At098Chunk02 : wChunk 1 98 2 = true := (Fast.chunk_eq 1 98 2).symm.trans (by decide +kernel)
private theorem w110At098Chunk03 : wChunk 1 98 3 = true := (Fast.chunk_eq 1 98 3).symm.trans (by decide +kernel)
private theorem w110At098Chunk04 : wChunk 1 98 4 = true := (Fast.chunk_eq 1 98 4).symm.trans (by decide +kernel)
private theorem w110At098Chunk05 : wChunk 1 98 5 = true := (Fast.chunk_eq 1 98 5).symm.trans (by decide +kernel)
private theorem w110At098 : (wTest 1) 98 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 98) = true
  simp only [List.all_cons,List.all_nil,w110At098Chunk00,w110At098Chunk01,w110At098Chunk02,w110At098Chunk03,w110At098Chunk04,w110At098Chunk05,Bool.and_self]
theorem w110Pass : w110Ids.all (wTest 1) = true := by
  simp only [w110Ids,List.all_cons,List.all_nil,w110At090,w110At091,w110At092,w110At093,w110At094,w110At095,w110At096,w110At097,w110At098,Bool.and_self]

end Frankl.Certificate.Data
