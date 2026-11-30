module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w111Ids : List ℕ := [99,100,101,102,103,104,105,106,107]
private theorem w111At099Chunk00 : wChunk 1 99 0 = true := (Fast.chunk_eq 1 99 0).symm.trans (by decide +kernel)
private theorem w111At099Chunk01 : wChunk 1 99 1 = true := (Fast.chunk_eq 1 99 1).symm.trans (by decide +kernel)
private theorem w111At099Chunk02 : wChunk 1 99 2 = true := (Fast.chunk_eq 1 99 2).symm.trans (by decide +kernel)
private theorem w111At099Chunk03 : wChunk 1 99 3 = true := (Fast.chunk_eq 1 99 3).symm.trans (by decide +kernel)
private theorem w111At099Chunk04 : wChunk 1 99 4 = true := (Fast.chunk_eq 1 99 4).symm.trans (by decide +kernel)
private theorem w111At099Chunk05 : wChunk 1 99 5 = true := (Fast.chunk_eq 1 99 5).symm.trans (by decide +kernel)
private theorem w111At099 : (wTest 1) 99 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 99) = true
  simp only [List.all_cons,List.all_nil,w111At099Chunk00,w111At099Chunk01,w111At099Chunk02,w111At099Chunk03,w111At099Chunk04,w111At099Chunk05,Bool.and_self]
private theorem w111At100Chunk00 : wChunk 1 100 0 = true := (Fast.chunk_eq 1 100 0).symm.trans (by decide +kernel)
private theorem w111At100Chunk01 : wChunk 1 100 1 = true := (Fast.chunk_eq 1 100 1).symm.trans (by decide +kernel)
private theorem w111At100Chunk02 : wChunk 1 100 2 = true := (Fast.chunk_eq 1 100 2).symm.trans (by decide +kernel)
private theorem w111At100Chunk03 : wChunk 1 100 3 = true := (Fast.chunk_eq 1 100 3).symm.trans (by decide +kernel)
private theorem w111At100Chunk04 : wChunk 1 100 4 = true := (Fast.chunk_eq 1 100 4).symm.trans (by decide +kernel)
private theorem w111At100Chunk05 : wChunk 1 100 5 = true := (Fast.chunk_eq 1 100 5).symm.trans (by decide +kernel)
private theorem w111At100 : (wTest 1) 100 = true := by
  change [0,1,2,3,4,5].all (wChunk 1 100) = true
  simp only [List.all_cons,List.all_nil,w111At100Chunk00,w111At100Chunk01,w111At100Chunk02,w111At100Chunk03,w111At100Chunk04,w111At100Chunk05,Bool.and_self]
private theorem w111At101Chunk00 : wChunk 1 101 0 = true := (Fast.chunk_eq 1 101 0).symm.trans (by decide +kernel)
private theorem w111At101Chunk01 : wChunk 1 101 1 = true := (Fast.chunk_eq 1 101 1).symm.trans (by decide +kernel)
private theorem w111At101Chunk02 : wChunk 1 101 2 = true := (Fast.chunk_eq 1 101 2).symm.trans (by decide +kernel)
private theorem w111At101Chunk03 : wChunk 1 101 3 = true := (Fast.chunk_eq 1 101 3).symm.trans (by decide +kernel)
private theorem w111At101Chunk04 : wChunk 1 101 4 = true := (Fast.chunk_eq 1 101 4).symm.trans (by decide +kernel)
private theorem w111At101 : (wTest 1) 101 = true := by
  change [0,1,2,3,4].all (wChunk 1 101) = true
  simp only [List.all_cons,List.all_nil,w111At101Chunk00,w111At101Chunk01,w111At101Chunk02,w111At101Chunk03,w111At101Chunk04,Bool.and_self]
private theorem w111At102Chunk00 : wChunk 1 102 0 = true := (Fast.chunk_eq 1 102 0).symm.trans (by decide +kernel)
private theorem w111At102Chunk01 : wChunk 1 102 1 = true := (Fast.chunk_eq 1 102 1).symm.trans (by decide +kernel)
private theorem w111At102Chunk02 : wChunk 1 102 2 = true := (Fast.chunk_eq 1 102 2).symm.trans (by decide +kernel)
private theorem w111At102Chunk03 : wChunk 1 102 3 = true := (Fast.chunk_eq 1 102 3).symm.trans (by decide +kernel)
private theorem w111At102Chunk04 : wChunk 1 102 4 = true := (Fast.chunk_eq 1 102 4).symm.trans (by decide +kernel)
private theorem w111At102 : (wTest 1) 102 = true := by
  change [0,1,2,3,4].all (wChunk 1 102) = true
  simp only [List.all_cons,List.all_nil,w111At102Chunk00,w111At102Chunk01,w111At102Chunk02,w111At102Chunk03,w111At102Chunk04,Bool.and_self]
private theorem w111At103Chunk00 : wChunk 1 103 0 = true := (Fast.chunk_eq 1 103 0).symm.trans (by decide +kernel)
private theorem w111At103Chunk01 : wChunk 1 103 1 = true := (Fast.chunk_eq 1 103 1).symm.trans (by decide +kernel)
private theorem w111At103Chunk02 : wChunk 1 103 2 = true := (Fast.chunk_eq 1 103 2).symm.trans (by decide +kernel)
private theorem w111At103Chunk03 : wChunk 1 103 3 = true := (Fast.chunk_eq 1 103 3).symm.trans (by decide +kernel)
private theorem w111At103Chunk04 : wChunk 1 103 4 = true := (Fast.chunk_eq 1 103 4).symm.trans (by decide +kernel)
private theorem w111At103 : (wTest 1) 103 = true := by
  change [0,1,2,3,4].all (wChunk 1 103) = true
  simp only [List.all_cons,List.all_nil,w111At103Chunk00,w111At103Chunk01,w111At103Chunk02,w111At103Chunk03,w111At103Chunk04,Bool.and_self]
private theorem w111At104Chunk00 : wChunk 1 104 0 = true := (Fast.chunk_eq 1 104 0).symm.trans (by decide +kernel)
private theorem w111At104Chunk01 : wChunk 1 104 1 = true := (Fast.chunk_eq 1 104 1).symm.trans (by decide +kernel)
private theorem w111At104Chunk02 : wChunk 1 104 2 = true := (Fast.chunk_eq 1 104 2).symm.trans (by decide +kernel)
private theorem w111At104Chunk03 : wChunk 1 104 3 = true := (Fast.chunk_eq 1 104 3).symm.trans (by decide +kernel)
private theorem w111At104Chunk04 : wChunk 1 104 4 = true := (Fast.chunk_eq 1 104 4).symm.trans (by decide +kernel)
private theorem w111At104 : (wTest 1) 104 = true := by
  change [0,1,2,3,4].all (wChunk 1 104) = true
  simp only [List.all_cons,List.all_nil,w111At104Chunk00,w111At104Chunk01,w111At104Chunk02,w111At104Chunk03,w111At104Chunk04,Bool.and_self]
private theorem w111At105Chunk00 : wChunk 1 105 0 = true := (Fast.chunk_eq 1 105 0).symm.trans (by decide +kernel)
private theorem w111At105Chunk01 : wChunk 1 105 1 = true := (Fast.chunk_eq 1 105 1).symm.trans (by decide +kernel)
private theorem w111At105Chunk02 : wChunk 1 105 2 = true := (Fast.chunk_eq 1 105 2).symm.trans (by decide +kernel)
private theorem w111At105Chunk03 : wChunk 1 105 3 = true := (Fast.chunk_eq 1 105 3).symm.trans (by decide +kernel)
private theorem w111At105Chunk04 : wChunk 1 105 4 = true := (Fast.chunk_eq 1 105 4).symm.trans (by decide +kernel)
private theorem w111At105 : (wTest 1) 105 = true := by
  change [0,1,2,3,4].all (wChunk 1 105) = true
  simp only [List.all_cons,List.all_nil,w111At105Chunk00,w111At105Chunk01,w111At105Chunk02,w111At105Chunk03,w111At105Chunk04,Bool.and_self]
private theorem w111At106Chunk00 : wChunk 1 106 0 = true := (Fast.chunk_eq 1 106 0).symm.trans (by decide +kernel)
private theorem w111At106Chunk01 : wChunk 1 106 1 = true := (Fast.chunk_eq 1 106 1).symm.trans (by decide +kernel)
private theorem w111At106Chunk02 : wChunk 1 106 2 = true := (Fast.chunk_eq 1 106 2).symm.trans (by decide +kernel)
private theorem w111At106Chunk03 : wChunk 1 106 3 = true := (Fast.chunk_eq 1 106 3).symm.trans (by decide +kernel)
private theorem w111At106Chunk04 : wChunk 1 106 4 = true := (Fast.chunk_eq 1 106 4).symm.trans (by decide +kernel)
private theorem w111At106 : (wTest 1) 106 = true := by
  change [0,1,2,3,4].all (wChunk 1 106) = true
  simp only [List.all_cons,List.all_nil,w111At106Chunk00,w111At106Chunk01,w111At106Chunk02,w111At106Chunk03,w111At106Chunk04,Bool.and_self]
private theorem w111At107Chunk00 : wChunk 1 107 0 = true := (Fast.chunk_eq 1 107 0).symm.trans (by decide +kernel)
private theorem w111At107Chunk01 : wChunk 1 107 1 = true := (Fast.chunk_eq 1 107 1).symm.trans (by decide +kernel)
private theorem w111At107Chunk02 : wChunk 1 107 2 = true := (Fast.chunk_eq 1 107 2).symm.trans (by decide +kernel)
private theorem w111At107Chunk03 : wChunk 1 107 3 = true := (Fast.chunk_eq 1 107 3).symm.trans (by decide +kernel)
private theorem w111At107Chunk04 : wChunk 1 107 4 = true := (Fast.chunk_eq 1 107 4).symm.trans (by decide +kernel)
private theorem w111At107 : (wTest 1) 107 = true := by
  change [0,1,2,3,4].all (wChunk 1 107) = true
  simp only [List.all_cons,List.all_nil,w111At107Chunk00,w111At107Chunk01,w111At107Chunk02,w111At107Chunk03,w111At107Chunk04,Bool.and_self]
theorem w111Pass : w111Ids.all (wTest 1) = true := by
  simp only [w111Ids,List.all_cons,List.all_nil,w111At099,w111At100,w111At101,w111At102,w111At103,w111At104,w111At105,w111At106,w111At107,Bool.and_self]

end Frankl.Certificate.Data
