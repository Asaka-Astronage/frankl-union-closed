module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w010Ids : List ℕ := [90,91,92,93,94,95,96,97,98]
private theorem w010At090Chunk00 : wChunk 0 90 0 = true := (Fast.chunk_eq 0 90 0).symm.trans (by decide +kernel)
private theorem w010At090Chunk01 : wChunk 0 90 1 = true := (Fast.chunk_eq 0 90 1).symm.trans (by decide +kernel)
private theorem w010At090Chunk02 : wChunk 0 90 2 = true := (Fast.chunk_eq 0 90 2).symm.trans (by decide +kernel)
private theorem w010At090Chunk03 : wChunk 0 90 3 = true := (Fast.chunk_eq 0 90 3).symm.trans (by decide +kernel)
private theorem w010At090Chunk04 : wChunk 0 90 4 = true := (Fast.chunk_eq 0 90 4).symm.trans (by decide +kernel)
private theorem w010At090Chunk05 : wChunk 0 90 5 = true := (Fast.chunk_eq 0 90 5).symm.trans (by decide +kernel)
private theorem w010At090Chunk06 : wChunk 0 90 6 = true := (Fast.chunk_eq 0 90 6).symm.trans (by decide +kernel)
private theorem w010At090 : (wTest 0) 90 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 90) = true
  simp only [List.all_cons,List.all_nil,w010At090Chunk00,w010At090Chunk01,w010At090Chunk02,w010At090Chunk03,w010At090Chunk04,w010At090Chunk05,w010At090Chunk06,Bool.and_self]
private theorem w010At091Chunk00 : wChunk 0 91 0 = true := (Fast.chunk_eq 0 91 0).symm.trans (by decide +kernel)
private theorem w010At091Chunk01 : wChunk 0 91 1 = true := (Fast.chunk_eq 0 91 1).symm.trans (by decide +kernel)
private theorem w010At091Chunk02 : wChunk 0 91 2 = true := (Fast.chunk_eq 0 91 2).symm.trans (by decide +kernel)
private theorem w010At091Chunk03 : wChunk 0 91 3 = true := (Fast.chunk_eq 0 91 3).symm.trans (by decide +kernel)
private theorem w010At091Chunk04 : wChunk 0 91 4 = true := (Fast.chunk_eq 0 91 4).symm.trans (by decide +kernel)
private theorem w010At091Chunk05 : wChunk 0 91 5 = true := (Fast.chunk_eq 0 91 5).symm.trans (by decide +kernel)
private theorem w010At091Chunk06 : wChunk 0 91 6 = true := (Fast.chunk_eq 0 91 6).symm.trans (by decide +kernel)
private theorem w010At091 : (wTest 0) 91 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 91) = true
  simp only [List.all_cons,List.all_nil,w010At091Chunk00,w010At091Chunk01,w010At091Chunk02,w010At091Chunk03,w010At091Chunk04,w010At091Chunk05,w010At091Chunk06,Bool.and_self]
private theorem w010At092Chunk00 : wChunk 0 92 0 = true := (Fast.chunk_eq 0 92 0).symm.trans (by decide +kernel)
private theorem w010At092Chunk01 : wChunk 0 92 1 = true := (Fast.chunk_eq 0 92 1).symm.trans (by decide +kernel)
private theorem w010At092Chunk02 : wChunk 0 92 2 = true := (Fast.chunk_eq 0 92 2).symm.trans (by decide +kernel)
private theorem w010At092Chunk03 : wChunk 0 92 3 = true := (Fast.chunk_eq 0 92 3).symm.trans (by decide +kernel)
private theorem w010At092Chunk04 : wChunk 0 92 4 = true := (Fast.chunk_eq 0 92 4).symm.trans (by decide +kernel)
private theorem w010At092Chunk05 : wChunk 0 92 5 = true := (Fast.chunk_eq 0 92 5).symm.trans (by decide +kernel)
private theorem w010At092Chunk06 : wChunk 0 92 6 = true := (Fast.chunk_eq 0 92 6).symm.trans (by decide +kernel)
private theorem w010At092 : (wTest 0) 92 = true := by
  change [0,1,2,3,4,5,6].all (wChunk 0 92) = true
  simp only [List.all_cons,List.all_nil,w010At092Chunk00,w010At092Chunk01,w010At092Chunk02,w010At092Chunk03,w010At092Chunk04,w010At092Chunk05,w010At092Chunk06,Bool.and_self]
private theorem w010At093Chunk00 : wChunk 0 93 0 = true := (Fast.chunk_eq 0 93 0).symm.trans (by decide +kernel)
private theorem w010At093Chunk01 : wChunk 0 93 1 = true := (Fast.chunk_eq 0 93 1).symm.trans (by decide +kernel)
private theorem w010At093Chunk02 : wChunk 0 93 2 = true := (Fast.chunk_eq 0 93 2).symm.trans (by decide +kernel)
private theorem w010At093Chunk03 : wChunk 0 93 3 = true := (Fast.chunk_eq 0 93 3).symm.trans (by decide +kernel)
private theorem w010At093Chunk04 : wChunk 0 93 4 = true := (Fast.chunk_eq 0 93 4).symm.trans (by decide +kernel)
private theorem w010At093Chunk05 : wChunk 0 93 5 = true := (Fast.chunk_eq 0 93 5).symm.trans (by decide +kernel)
private theorem w010At093 : (wTest 0) 93 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 93) = true
  simp only [List.all_cons,List.all_nil,w010At093Chunk00,w010At093Chunk01,w010At093Chunk02,w010At093Chunk03,w010At093Chunk04,w010At093Chunk05,Bool.and_self]
private theorem w010At094Chunk00 : wChunk 0 94 0 = true := (Fast.chunk_eq 0 94 0).symm.trans (by decide +kernel)
private theorem w010At094Chunk01 : wChunk 0 94 1 = true := (Fast.chunk_eq 0 94 1).symm.trans (by decide +kernel)
private theorem w010At094Chunk02 : wChunk 0 94 2 = true := (Fast.chunk_eq 0 94 2).symm.trans (by decide +kernel)
private theorem w010At094Chunk03 : wChunk 0 94 3 = true := (Fast.chunk_eq 0 94 3).symm.trans (by decide +kernel)
private theorem w010At094Chunk04 : wChunk 0 94 4 = true := (Fast.chunk_eq 0 94 4).symm.trans (by decide +kernel)
private theorem w010At094Chunk05 : wChunk 0 94 5 = true := (Fast.chunk_eq 0 94 5).symm.trans (by decide +kernel)
private theorem w010At094 : (wTest 0) 94 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 94) = true
  simp only [List.all_cons,List.all_nil,w010At094Chunk00,w010At094Chunk01,w010At094Chunk02,w010At094Chunk03,w010At094Chunk04,w010At094Chunk05,Bool.and_self]
private theorem w010At095Chunk00 : wChunk 0 95 0 = true := (Fast.chunk_eq 0 95 0).symm.trans (by decide +kernel)
private theorem w010At095Chunk01 : wChunk 0 95 1 = true := (Fast.chunk_eq 0 95 1).symm.trans (by decide +kernel)
private theorem w010At095Chunk02 : wChunk 0 95 2 = true := (Fast.chunk_eq 0 95 2).symm.trans (by decide +kernel)
private theorem w010At095Chunk03 : wChunk 0 95 3 = true := (Fast.chunk_eq 0 95 3).symm.trans (by decide +kernel)
private theorem w010At095Chunk04 : wChunk 0 95 4 = true := (Fast.chunk_eq 0 95 4).symm.trans (by decide +kernel)
private theorem w010At095Chunk05 : wChunk 0 95 5 = true := (Fast.chunk_eq 0 95 5).symm.trans (by decide +kernel)
private theorem w010At095 : (wTest 0) 95 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 95) = true
  simp only [List.all_cons,List.all_nil,w010At095Chunk00,w010At095Chunk01,w010At095Chunk02,w010At095Chunk03,w010At095Chunk04,w010At095Chunk05,Bool.and_self]
private theorem w010At096Chunk00 : wChunk 0 96 0 = true := (Fast.chunk_eq 0 96 0).symm.trans (by decide +kernel)
private theorem w010At096Chunk01 : wChunk 0 96 1 = true := (Fast.chunk_eq 0 96 1).symm.trans (by decide +kernel)
private theorem w010At096Chunk02 : wChunk 0 96 2 = true := (Fast.chunk_eq 0 96 2).symm.trans (by decide +kernel)
private theorem w010At096Chunk03 : wChunk 0 96 3 = true := (Fast.chunk_eq 0 96 3).symm.trans (by decide +kernel)
private theorem w010At096Chunk04 : wChunk 0 96 4 = true := (Fast.chunk_eq 0 96 4).symm.trans (by decide +kernel)
private theorem w010At096Chunk05 : wChunk 0 96 5 = true := (Fast.chunk_eq 0 96 5).symm.trans (by decide +kernel)
private theorem w010At096 : (wTest 0) 96 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 96) = true
  simp only [List.all_cons,List.all_nil,w010At096Chunk00,w010At096Chunk01,w010At096Chunk02,w010At096Chunk03,w010At096Chunk04,w010At096Chunk05,Bool.and_self]
private theorem w010At097Chunk00 : wChunk 0 97 0 = true := (Fast.chunk_eq 0 97 0).symm.trans (by decide +kernel)
private theorem w010At097Chunk01 : wChunk 0 97 1 = true := (Fast.chunk_eq 0 97 1).symm.trans (by decide +kernel)
private theorem w010At097Chunk02 : wChunk 0 97 2 = true := (Fast.chunk_eq 0 97 2).symm.trans (by decide +kernel)
private theorem w010At097Chunk03 : wChunk 0 97 3 = true := (Fast.chunk_eq 0 97 3).symm.trans (by decide +kernel)
private theorem w010At097Chunk04 : wChunk 0 97 4 = true := (Fast.chunk_eq 0 97 4).symm.trans (by decide +kernel)
private theorem w010At097Chunk05 : wChunk 0 97 5 = true := (Fast.chunk_eq 0 97 5).symm.trans (by decide +kernel)
private theorem w010At097 : (wTest 0) 97 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 97) = true
  simp only [List.all_cons,List.all_nil,w010At097Chunk00,w010At097Chunk01,w010At097Chunk02,w010At097Chunk03,w010At097Chunk04,w010At097Chunk05,Bool.and_self]
private theorem w010At098Chunk00 : wChunk 0 98 0 = true := (Fast.chunk_eq 0 98 0).symm.trans (by decide +kernel)
private theorem w010At098Chunk01 : wChunk 0 98 1 = true := (Fast.chunk_eq 0 98 1).symm.trans (by decide +kernel)
private theorem w010At098Chunk02 : wChunk 0 98 2 = true := (Fast.chunk_eq 0 98 2).symm.trans (by decide +kernel)
private theorem w010At098Chunk03 : wChunk 0 98 3 = true := (Fast.chunk_eq 0 98 3).symm.trans (by decide +kernel)
private theorem w010At098Chunk04 : wChunk 0 98 4 = true := (Fast.chunk_eq 0 98 4).symm.trans (by decide +kernel)
private theorem w010At098Chunk05 : wChunk 0 98 5 = true := (Fast.chunk_eq 0 98 5).symm.trans (by decide +kernel)
private theorem w010At098 : (wTest 0) 98 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 98) = true
  simp only [List.all_cons,List.all_nil,w010At098Chunk00,w010At098Chunk01,w010At098Chunk02,w010At098Chunk03,w010At098Chunk04,w010At098Chunk05,Bool.and_self]
theorem w010Pass : w010Ids.all (wTest 0) = true := by
  simp only [w010Ids,List.all_cons,List.all_nil,w010At090,w010At091,w010At092,w010At093,w010At094,w010At095,w010At096,w010At097,w010At098,Bool.and_self]

end Frankl.Certificate.Data
