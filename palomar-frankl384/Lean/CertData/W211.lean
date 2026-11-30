module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w211Ids : List ℕ := [99,100,101,102,103,104,105,106,107]
private theorem w211At099Chunk00 : wChunk 2 99 0 = true := (Fast.chunk_eq 2 99 0).symm.trans (by decide +kernel)
private theorem w211At099Chunk01 : wChunk 2 99 1 = true := (Fast.chunk_eq 2 99 1).symm.trans (by decide +kernel)
private theorem w211At099Chunk02 : wChunk 2 99 2 = true := (Fast.chunk_eq 2 99 2).symm.trans (by decide +kernel)
private theorem w211At099Chunk03 : wChunk 2 99 3 = true := (Fast.chunk_eq 2 99 3).symm.trans (by decide +kernel)
private theorem w211At099Chunk04 : wChunk 2 99 4 = true := (Fast.chunk_eq 2 99 4).symm.trans (by decide +kernel)
private theorem w211At099Chunk05 : wChunk 2 99 5 = true := (Fast.chunk_eq 2 99 5).symm.trans (by decide +kernel)
private theorem w211At099 : (wTest 2) 99 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 99) = true
  simp only [List.all_cons,List.all_nil,w211At099Chunk00,w211At099Chunk01,w211At099Chunk02,w211At099Chunk03,w211At099Chunk04,w211At099Chunk05,Bool.and_self]
private theorem w211At100Chunk00 : wChunk 2 100 0 = true := (Fast.chunk_eq 2 100 0).symm.trans (by decide +kernel)
private theorem w211At100Chunk01 : wChunk 2 100 1 = true := (Fast.chunk_eq 2 100 1).symm.trans (by decide +kernel)
private theorem w211At100Chunk02 : wChunk 2 100 2 = true := (Fast.chunk_eq 2 100 2).symm.trans (by decide +kernel)
private theorem w211At100Chunk03 : wChunk 2 100 3 = true := (Fast.chunk_eq 2 100 3).symm.trans (by decide +kernel)
private theorem w211At100Chunk04 : wChunk 2 100 4 = true := (Fast.chunk_eq 2 100 4).symm.trans (by decide +kernel)
private theorem w211At100Chunk05 : wChunk 2 100 5 = true := (Fast.chunk_eq 2 100 5).symm.trans (by decide +kernel)
private theorem w211At100 : (wTest 2) 100 = true := by
  change [0,1,2,3,4,5].all (wChunk 2 100) = true
  simp only [List.all_cons,List.all_nil,w211At100Chunk00,w211At100Chunk01,w211At100Chunk02,w211At100Chunk03,w211At100Chunk04,w211At100Chunk05,Bool.and_self]
private theorem w211At101Chunk00 : wChunk 2 101 0 = true := (Fast.chunk_eq 2 101 0).symm.trans (by decide +kernel)
private theorem w211At101Chunk01 : wChunk 2 101 1 = true := (Fast.chunk_eq 2 101 1).symm.trans (by decide +kernel)
private theorem w211At101Chunk02 : wChunk 2 101 2 = true := (Fast.chunk_eq 2 101 2).symm.trans (by decide +kernel)
private theorem w211At101Chunk03 : wChunk 2 101 3 = true := (Fast.chunk_eq 2 101 3).symm.trans (by decide +kernel)
private theorem w211At101Chunk04 : wChunk 2 101 4 = true := (Fast.chunk_eq 2 101 4).symm.trans (by decide +kernel)
private theorem w211At101 : (wTest 2) 101 = true := by
  change [0,1,2,3,4].all (wChunk 2 101) = true
  simp only [List.all_cons,List.all_nil,w211At101Chunk00,w211At101Chunk01,w211At101Chunk02,w211At101Chunk03,w211At101Chunk04,Bool.and_self]
private theorem w211At102Chunk00 : wChunk 2 102 0 = true := (Fast.chunk_eq 2 102 0).symm.trans (by decide +kernel)
private theorem w211At102Chunk01 : wChunk 2 102 1 = true := (Fast.chunk_eq 2 102 1).symm.trans (by decide +kernel)
private theorem w211At102Chunk02 : wChunk 2 102 2 = true := (Fast.chunk_eq 2 102 2).symm.trans (by decide +kernel)
private theorem w211At102Chunk03 : wChunk 2 102 3 = true := (Fast.chunk_eq 2 102 3).symm.trans (by decide +kernel)
private theorem w211At102Chunk04 : wChunk 2 102 4 = true := (Fast.chunk_eq 2 102 4).symm.trans (by decide +kernel)
private theorem w211At102 : (wTest 2) 102 = true := by
  change [0,1,2,3,4].all (wChunk 2 102) = true
  simp only [List.all_cons,List.all_nil,w211At102Chunk00,w211At102Chunk01,w211At102Chunk02,w211At102Chunk03,w211At102Chunk04,Bool.and_self]
private theorem w211At103Chunk00 : wChunk 2 103 0 = true := (Fast.chunk_eq 2 103 0).symm.trans (by decide +kernel)
private theorem w211At103Chunk01 : wChunk 2 103 1 = true := (Fast.chunk_eq 2 103 1).symm.trans (by decide +kernel)
private theorem w211At103Chunk02 : wChunk 2 103 2 = true := (Fast.chunk_eq 2 103 2).symm.trans (by decide +kernel)
private theorem w211At103Chunk03 : wChunk 2 103 3 = true := (Fast.chunk_eq 2 103 3).symm.trans (by decide +kernel)
private theorem w211At103Chunk04 : wChunk 2 103 4 = true := (Fast.chunk_eq 2 103 4).symm.trans (by decide +kernel)
private theorem w211At103 : (wTest 2) 103 = true := by
  change [0,1,2,3,4].all (wChunk 2 103) = true
  simp only [List.all_cons,List.all_nil,w211At103Chunk00,w211At103Chunk01,w211At103Chunk02,w211At103Chunk03,w211At103Chunk04,Bool.and_self]
private theorem w211At104Chunk00 : wChunk 2 104 0 = true := (Fast.chunk_eq 2 104 0).symm.trans (by decide +kernel)
private theorem w211At104Chunk01 : wChunk 2 104 1 = true := (Fast.chunk_eq 2 104 1).symm.trans (by decide +kernel)
private theorem w211At104Chunk02 : wChunk 2 104 2 = true := (Fast.chunk_eq 2 104 2).symm.trans (by decide +kernel)
private theorem w211At104Chunk03 : wChunk 2 104 3 = true := (Fast.chunk_eq 2 104 3).symm.trans (by decide +kernel)
private theorem w211At104Chunk04 : wChunk 2 104 4 = true := (Fast.chunk_eq 2 104 4).symm.trans (by decide +kernel)
private theorem w211At104 : (wTest 2) 104 = true := by
  change [0,1,2,3,4].all (wChunk 2 104) = true
  simp only [List.all_cons,List.all_nil,w211At104Chunk00,w211At104Chunk01,w211At104Chunk02,w211At104Chunk03,w211At104Chunk04,Bool.and_self]
private theorem w211At105Chunk00 : wChunk 2 105 0 = true := (Fast.chunk_eq 2 105 0).symm.trans (by decide +kernel)
private theorem w211At105Chunk01 : wChunk 2 105 1 = true := (Fast.chunk_eq 2 105 1).symm.trans (by decide +kernel)
private theorem w211At105Chunk02 : wChunk 2 105 2 = true := (Fast.chunk_eq 2 105 2).symm.trans (by decide +kernel)
private theorem w211At105Chunk03 : wChunk 2 105 3 = true := (Fast.chunk_eq 2 105 3).symm.trans (by decide +kernel)
private theorem w211At105Chunk04 : wChunk 2 105 4 = true := (Fast.chunk_eq 2 105 4).symm.trans (by decide +kernel)
private theorem w211At105 : (wTest 2) 105 = true := by
  change [0,1,2,3,4].all (wChunk 2 105) = true
  simp only [List.all_cons,List.all_nil,w211At105Chunk00,w211At105Chunk01,w211At105Chunk02,w211At105Chunk03,w211At105Chunk04,Bool.and_self]
private theorem w211At106Chunk00 : wChunk 2 106 0 = true := (Fast.chunk_eq 2 106 0).symm.trans (by decide +kernel)
private theorem w211At106Chunk01 : wChunk 2 106 1 = true := (Fast.chunk_eq 2 106 1).symm.trans (by decide +kernel)
private theorem w211At106Chunk02 : wChunk 2 106 2 = true := (Fast.chunk_eq 2 106 2).symm.trans (by decide +kernel)
private theorem w211At106Chunk03 : wChunk 2 106 3 = true := (Fast.chunk_eq 2 106 3).symm.trans (by decide +kernel)
private theorem w211At106Chunk04 : wChunk 2 106 4 = true := (Fast.chunk_eq 2 106 4).symm.trans (by decide +kernel)
private theorem w211At106 : (wTest 2) 106 = true := by
  change [0,1,2,3,4].all (wChunk 2 106) = true
  simp only [List.all_cons,List.all_nil,w211At106Chunk00,w211At106Chunk01,w211At106Chunk02,w211At106Chunk03,w211At106Chunk04,Bool.and_self]
private theorem w211At107Chunk00 : wChunk 2 107 0 = true := (Fast.chunk_eq 2 107 0).symm.trans (by decide +kernel)
private theorem w211At107Chunk01 : wChunk 2 107 1 = true := (Fast.chunk_eq 2 107 1).symm.trans (by decide +kernel)
private theorem w211At107Chunk02 : wChunk 2 107 2 = true := (Fast.chunk_eq 2 107 2).symm.trans (by decide +kernel)
private theorem w211At107Chunk03 : wChunk 2 107 3 = true := (Fast.chunk_eq 2 107 3).symm.trans (by decide +kernel)
private theorem w211At107Chunk04 : wChunk 2 107 4 = true := (Fast.chunk_eq 2 107 4).symm.trans (by decide +kernel)
private theorem w211At107 : (wTest 2) 107 = true := by
  change [0,1,2,3,4].all (wChunk 2 107) = true
  simp only [List.all_cons,List.all_nil,w211At107Chunk00,w211At107Chunk01,w211At107Chunk02,w211At107Chunk03,w211At107Chunk04,Bool.and_self]
theorem w211Pass : w211Ids.all (wTest 2) = true := by
  simp only [w211Ids,List.all_cons,List.all_nil,w211At099,w211At100,w211At101,w211At102,w211At103,w211At104,w211At105,w211At106,w211At107,Bool.and_self]

end Frankl.Certificate.Data
