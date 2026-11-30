module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w011Ids : List ℕ := [99,100,101,102,103,104,105,106,107]
private theorem w011At099Chunk00 : wChunk 0 99 0 = true := (Fast.chunk_eq 0 99 0).symm.trans (by decide +kernel)
private theorem w011At099Chunk01 : wChunk 0 99 1 = true := (Fast.chunk_eq 0 99 1).symm.trans (by decide +kernel)
private theorem w011At099Chunk02 : wChunk 0 99 2 = true := (Fast.chunk_eq 0 99 2).symm.trans (by decide +kernel)
private theorem w011At099Chunk03 : wChunk 0 99 3 = true := (Fast.chunk_eq 0 99 3).symm.trans (by decide +kernel)
private theorem w011At099Chunk04 : wChunk 0 99 4 = true := (Fast.chunk_eq 0 99 4).symm.trans (by decide +kernel)
private theorem w011At099Chunk05 : wChunk 0 99 5 = true := (Fast.chunk_eq 0 99 5).symm.trans (by decide +kernel)
private theorem w011At099 : (wTest 0) 99 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 99) = true
  simp only [List.all_cons,List.all_nil,w011At099Chunk00,w011At099Chunk01,w011At099Chunk02,w011At099Chunk03,w011At099Chunk04,w011At099Chunk05,Bool.and_self]
private theorem w011At100Chunk00 : wChunk 0 100 0 = true := (Fast.chunk_eq 0 100 0).symm.trans (by decide +kernel)
private theorem w011At100Chunk01 : wChunk 0 100 1 = true := (Fast.chunk_eq 0 100 1).symm.trans (by decide +kernel)
private theorem w011At100Chunk02 : wChunk 0 100 2 = true := (Fast.chunk_eq 0 100 2).symm.trans (by decide +kernel)
private theorem w011At100Chunk03 : wChunk 0 100 3 = true := (Fast.chunk_eq 0 100 3).symm.trans (by decide +kernel)
private theorem w011At100Chunk04 : wChunk 0 100 4 = true := (Fast.chunk_eq 0 100 4).symm.trans (by decide +kernel)
private theorem w011At100Chunk05 : wChunk 0 100 5 = true := (Fast.chunk_eq 0 100 5).symm.trans (by decide +kernel)
private theorem w011At100 : (wTest 0) 100 = true := by
  change [0,1,2,3,4,5].all (wChunk 0 100) = true
  simp only [List.all_cons,List.all_nil,w011At100Chunk00,w011At100Chunk01,w011At100Chunk02,w011At100Chunk03,w011At100Chunk04,w011At100Chunk05,Bool.and_self]
private theorem w011At101Chunk00 : wChunk 0 101 0 = true := (Fast.chunk_eq 0 101 0).symm.trans (by decide +kernel)
private theorem w011At101Chunk01 : wChunk 0 101 1 = true := (Fast.chunk_eq 0 101 1).symm.trans (by decide +kernel)
private theorem w011At101Chunk02 : wChunk 0 101 2 = true := (Fast.chunk_eq 0 101 2).symm.trans (by decide +kernel)
private theorem w011At101Chunk03 : wChunk 0 101 3 = true := (Fast.chunk_eq 0 101 3).symm.trans (by decide +kernel)
private theorem w011At101Chunk04 : wChunk 0 101 4 = true := (Fast.chunk_eq 0 101 4).symm.trans (by decide +kernel)
private theorem w011At101 : (wTest 0) 101 = true := by
  change [0,1,2,3,4].all (wChunk 0 101) = true
  simp only [List.all_cons,List.all_nil,w011At101Chunk00,w011At101Chunk01,w011At101Chunk02,w011At101Chunk03,w011At101Chunk04,Bool.and_self]
private theorem w011At102Chunk00 : wChunk 0 102 0 = true := (Fast.chunk_eq 0 102 0).symm.trans (by decide +kernel)
private theorem w011At102Chunk01 : wChunk 0 102 1 = true := (Fast.chunk_eq 0 102 1).symm.trans (by decide +kernel)
private theorem w011At102Chunk02 : wChunk 0 102 2 = true := (Fast.chunk_eq 0 102 2).symm.trans (by decide +kernel)
private theorem w011At102Chunk03 : wChunk 0 102 3 = true := (Fast.chunk_eq 0 102 3).symm.trans (by decide +kernel)
private theorem w011At102Chunk04 : wChunk 0 102 4 = true := (Fast.chunk_eq 0 102 4).symm.trans (by decide +kernel)
private theorem w011At102 : (wTest 0) 102 = true := by
  change [0,1,2,3,4].all (wChunk 0 102) = true
  simp only [List.all_cons,List.all_nil,w011At102Chunk00,w011At102Chunk01,w011At102Chunk02,w011At102Chunk03,w011At102Chunk04,Bool.and_self]
private theorem w011At103Chunk00 : wChunk 0 103 0 = true := (Fast.chunk_eq 0 103 0).symm.trans (by decide +kernel)
private theorem w011At103Chunk01 : wChunk 0 103 1 = true := (Fast.chunk_eq 0 103 1).symm.trans (by decide +kernel)
private theorem w011At103Chunk02 : wChunk 0 103 2 = true := (Fast.chunk_eq 0 103 2).symm.trans (by decide +kernel)
private theorem w011At103Chunk03 : wChunk 0 103 3 = true := (Fast.chunk_eq 0 103 3).symm.trans (by decide +kernel)
private theorem w011At103Chunk04 : wChunk 0 103 4 = true := (Fast.chunk_eq 0 103 4).symm.trans (by decide +kernel)
private theorem w011At103 : (wTest 0) 103 = true := by
  change [0,1,2,3,4].all (wChunk 0 103) = true
  simp only [List.all_cons,List.all_nil,w011At103Chunk00,w011At103Chunk01,w011At103Chunk02,w011At103Chunk03,w011At103Chunk04,Bool.and_self]
private theorem w011At104Chunk00 : wChunk 0 104 0 = true := (Fast.chunk_eq 0 104 0).symm.trans (by decide +kernel)
private theorem w011At104Chunk01 : wChunk 0 104 1 = true := (Fast.chunk_eq 0 104 1).symm.trans (by decide +kernel)
private theorem w011At104Chunk02 : wChunk 0 104 2 = true := (Fast.chunk_eq 0 104 2).symm.trans (by decide +kernel)
private theorem w011At104Chunk03 : wChunk 0 104 3 = true := (Fast.chunk_eq 0 104 3).symm.trans (by decide +kernel)
private theorem w011At104Chunk04 : wChunk 0 104 4 = true := (Fast.chunk_eq 0 104 4).symm.trans (by decide +kernel)
private theorem w011At104 : (wTest 0) 104 = true := by
  change [0,1,2,3,4].all (wChunk 0 104) = true
  simp only [List.all_cons,List.all_nil,w011At104Chunk00,w011At104Chunk01,w011At104Chunk02,w011At104Chunk03,w011At104Chunk04,Bool.and_self]
private theorem w011At105Chunk00 : wChunk 0 105 0 = true := (Fast.chunk_eq 0 105 0).symm.trans (by decide +kernel)
private theorem w011At105Chunk01 : wChunk 0 105 1 = true := (Fast.chunk_eq 0 105 1).symm.trans (by decide +kernel)
private theorem w011At105Chunk02 : wChunk 0 105 2 = true := (Fast.chunk_eq 0 105 2).symm.trans (by decide +kernel)
private theorem w011At105Chunk03 : wChunk 0 105 3 = true := (Fast.chunk_eq 0 105 3).symm.trans (by decide +kernel)
private theorem w011At105Chunk04 : wChunk 0 105 4 = true := (Fast.chunk_eq 0 105 4).symm.trans (by decide +kernel)
private theorem w011At105 : (wTest 0) 105 = true := by
  change [0,1,2,3,4].all (wChunk 0 105) = true
  simp only [List.all_cons,List.all_nil,w011At105Chunk00,w011At105Chunk01,w011At105Chunk02,w011At105Chunk03,w011At105Chunk04,Bool.and_self]
private theorem w011At106Chunk00 : wChunk 0 106 0 = true := (Fast.chunk_eq 0 106 0).symm.trans (by decide +kernel)
private theorem w011At106Chunk01 : wChunk 0 106 1 = true := (Fast.chunk_eq 0 106 1).symm.trans (by decide +kernel)
private theorem w011At106Chunk02 : wChunk 0 106 2 = true := (Fast.chunk_eq 0 106 2).symm.trans (by decide +kernel)
private theorem w011At106Chunk03 : wChunk 0 106 3 = true := (Fast.chunk_eq 0 106 3).symm.trans (by decide +kernel)
private theorem w011At106Chunk04 : wChunk 0 106 4 = true := (Fast.chunk_eq 0 106 4).symm.trans (by decide +kernel)
private theorem w011At106 : (wTest 0) 106 = true := by
  change [0,1,2,3,4].all (wChunk 0 106) = true
  simp only [List.all_cons,List.all_nil,w011At106Chunk00,w011At106Chunk01,w011At106Chunk02,w011At106Chunk03,w011At106Chunk04,Bool.and_self]
private theorem w011At107Chunk00 : wChunk 0 107 0 = true := (Fast.chunk_eq 0 107 0).symm.trans (by decide +kernel)
private theorem w011At107Chunk01 : wChunk 0 107 1 = true := (Fast.chunk_eq 0 107 1).symm.trans (by decide +kernel)
private theorem w011At107Chunk02 : wChunk 0 107 2 = true := (Fast.chunk_eq 0 107 2).symm.trans (by decide +kernel)
private theorem w011At107Chunk03 : wChunk 0 107 3 = true := (Fast.chunk_eq 0 107 3).symm.trans (by decide +kernel)
private theorem w011At107Chunk04 : wChunk 0 107 4 = true := (Fast.chunk_eq 0 107 4).symm.trans (by decide +kernel)
private theorem w011At107 : (wTest 0) 107 = true := by
  change [0,1,2,3,4].all (wChunk 0 107) = true
  simp only [List.all_cons,List.all_nil,w011At107Chunk00,w011At107Chunk01,w011At107Chunk02,w011At107Chunk03,w011At107Chunk04,Bool.and_self]
theorem w011Pass : w011Ids.all (wTest 0) = true := by
  simp only [w011Ids,List.all_cons,List.all_nil,w011At099,w011At100,w011At101,w011At102,w011At103,w011At104,w011At105,w011At106,w011At107,Bool.and_self]

end Frankl.Certificate.Data
