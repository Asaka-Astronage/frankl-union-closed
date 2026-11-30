module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w311Ids : List ℕ := [99,100,101,102,103,104,105,106,107]
private theorem w311At099Chunk00 : wChunk 3 99 0 = true := (Fast.chunk_eq 3 99 0).symm.trans (by decide +kernel)
private theorem w311At099Chunk01 : wChunk 3 99 1 = true := (Fast.chunk_eq 3 99 1).symm.trans (by decide +kernel)
private theorem w311At099Chunk02 : wChunk 3 99 2 = true := (Fast.chunk_eq 3 99 2).symm.trans (by decide +kernel)
private theorem w311At099Chunk03 : wChunk 3 99 3 = true := (Fast.chunk_eq 3 99 3).symm.trans (by decide +kernel)
private theorem w311At099Chunk04 : wChunk 3 99 4 = true := (Fast.chunk_eq 3 99 4).symm.trans (by decide +kernel)
private theorem w311At099Chunk05 : wChunk 3 99 5 = true := (Fast.chunk_eq 3 99 5).symm.trans (by decide +kernel)
private theorem w311At099 : (wTest 3) 99 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 99) = true
  simp only [List.all_cons,List.all_nil,w311At099Chunk00,w311At099Chunk01,w311At099Chunk02,w311At099Chunk03,w311At099Chunk04,w311At099Chunk05,Bool.and_self]
private theorem w311At100Chunk00 : wChunk 3 100 0 = true := (Fast.chunk_eq 3 100 0).symm.trans (by decide +kernel)
private theorem w311At100Chunk01 : wChunk 3 100 1 = true := (Fast.chunk_eq 3 100 1).symm.trans (by decide +kernel)
private theorem w311At100Chunk02 : wChunk 3 100 2 = true := (Fast.chunk_eq 3 100 2).symm.trans (by decide +kernel)
private theorem w311At100Chunk03 : wChunk 3 100 3 = true := (Fast.chunk_eq 3 100 3).symm.trans (by decide +kernel)
private theorem w311At100Chunk04 : wChunk 3 100 4 = true := (Fast.chunk_eq 3 100 4).symm.trans (by decide +kernel)
private theorem w311At100Chunk05 : wChunk 3 100 5 = true := (Fast.chunk_eq 3 100 5).symm.trans (by decide +kernel)
private theorem w311At100 : (wTest 3) 100 = true := by
  change [0,1,2,3,4,5].all (wChunk 3 100) = true
  simp only [List.all_cons,List.all_nil,w311At100Chunk00,w311At100Chunk01,w311At100Chunk02,w311At100Chunk03,w311At100Chunk04,w311At100Chunk05,Bool.and_self]
private theorem w311At101Chunk00 : wChunk 3 101 0 = true := (Fast.chunk_eq 3 101 0).symm.trans (by decide +kernel)
private theorem w311At101Chunk01 : wChunk 3 101 1 = true := (Fast.chunk_eq 3 101 1).symm.trans (by decide +kernel)
private theorem w311At101Chunk02 : wChunk 3 101 2 = true := (Fast.chunk_eq 3 101 2).symm.trans (by decide +kernel)
private theorem w311At101Chunk03 : wChunk 3 101 3 = true := (Fast.chunk_eq 3 101 3).symm.trans (by decide +kernel)
private theorem w311At101Chunk04 : wChunk 3 101 4 = true := (Fast.chunk_eq 3 101 4).symm.trans (by decide +kernel)
private theorem w311At101 : (wTest 3) 101 = true := by
  change [0,1,2,3,4].all (wChunk 3 101) = true
  simp only [List.all_cons,List.all_nil,w311At101Chunk00,w311At101Chunk01,w311At101Chunk02,w311At101Chunk03,w311At101Chunk04,Bool.and_self]
private theorem w311At102Chunk00 : wChunk 3 102 0 = true := (Fast.chunk_eq 3 102 0).symm.trans (by decide +kernel)
private theorem w311At102Chunk01 : wChunk 3 102 1 = true := (Fast.chunk_eq 3 102 1).symm.trans (by decide +kernel)
private theorem w311At102Chunk02 : wChunk 3 102 2 = true := (Fast.chunk_eq 3 102 2).symm.trans (by decide +kernel)
private theorem w311At102Chunk03 : wChunk 3 102 3 = true := (Fast.chunk_eq 3 102 3).symm.trans (by decide +kernel)
private theorem w311At102Chunk04 : wChunk 3 102 4 = true := (Fast.chunk_eq 3 102 4).symm.trans (by decide +kernel)
private theorem w311At102 : (wTest 3) 102 = true := by
  change [0,1,2,3,4].all (wChunk 3 102) = true
  simp only [List.all_cons,List.all_nil,w311At102Chunk00,w311At102Chunk01,w311At102Chunk02,w311At102Chunk03,w311At102Chunk04,Bool.and_self]
private theorem w311At103Chunk00 : wChunk 3 103 0 = true := (Fast.chunk_eq 3 103 0).symm.trans (by decide +kernel)
private theorem w311At103Chunk01 : wChunk 3 103 1 = true := (Fast.chunk_eq 3 103 1).symm.trans (by decide +kernel)
private theorem w311At103Chunk02 : wChunk 3 103 2 = true := (Fast.chunk_eq 3 103 2).symm.trans (by decide +kernel)
private theorem w311At103Chunk03 : wChunk 3 103 3 = true := (Fast.chunk_eq 3 103 3).symm.trans (by decide +kernel)
private theorem w311At103Chunk04 : wChunk 3 103 4 = true := (Fast.chunk_eq 3 103 4).symm.trans (by decide +kernel)
private theorem w311At103 : (wTest 3) 103 = true := by
  change [0,1,2,3,4].all (wChunk 3 103) = true
  simp only [List.all_cons,List.all_nil,w311At103Chunk00,w311At103Chunk01,w311At103Chunk02,w311At103Chunk03,w311At103Chunk04,Bool.and_self]
private theorem w311At104Chunk00 : wChunk 3 104 0 = true := (Fast.chunk_eq 3 104 0).symm.trans (by decide +kernel)
private theorem w311At104Chunk01 : wChunk 3 104 1 = true := (Fast.chunk_eq 3 104 1).symm.trans (by decide +kernel)
private theorem w311At104Chunk02 : wChunk 3 104 2 = true := (Fast.chunk_eq 3 104 2).symm.trans (by decide +kernel)
private theorem w311At104Chunk03 : wChunk 3 104 3 = true := (Fast.chunk_eq 3 104 3).symm.trans (by decide +kernel)
private theorem w311At104Chunk04 : wChunk 3 104 4 = true := (Fast.chunk_eq 3 104 4).symm.trans (by decide +kernel)
private theorem w311At104 : (wTest 3) 104 = true := by
  change [0,1,2,3,4].all (wChunk 3 104) = true
  simp only [List.all_cons,List.all_nil,w311At104Chunk00,w311At104Chunk01,w311At104Chunk02,w311At104Chunk03,w311At104Chunk04,Bool.and_self]
private theorem w311At105Chunk00 : wChunk 3 105 0 = true := (Fast.chunk_eq 3 105 0).symm.trans (by decide +kernel)
private theorem w311At105Chunk01 : wChunk 3 105 1 = true := (Fast.chunk_eq 3 105 1).symm.trans (by decide +kernel)
private theorem w311At105Chunk02 : wChunk 3 105 2 = true := (Fast.chunk_eq 3 105 2).symm.trans (by decide +kernel)
private theorem w311At105Chunk03 : wChunk 3 105 3 = true := (Fast.chunk_eq 3 105 3).symm.trans (by decide +kernel)
private theorem w311At105Chunk04 : wChunk 3 105 4 = true := (Fast.chunk_eq 3 105 4).symm.trans (by decide +kernel)
private theorem w311At105 : (wTest 3) 105 = true := by
  change [0,1,2,3,4].all (wChunk 3 105) = true
  simp only [List.all_cons,List.all_nil,w311At105Chunk00,w311At105Chunk01,w311At105Chunk02,w311At105Chunk03,w311At105Chunk04,Bool.and_self]
private theorem w311At106Chunk00 : wChunk 3 106 0 = true := (Fast.chunk_eq 3 106 0).symm.trans (by decide +kernel)
private theorem w311At106Chunk01 : wChunk 3 106 1 = true := (Fast.chunk_eq 3 106 1).symm.trans (by decide +kernel)
private theorem w311At106Chunk02 : wChunk 3 106 2 = true := (Fast.chunk_eq 3 106 2).symm.trans (by decide +kernel)
private theorem w311At106Chunk03 : wChunk 3 106 3 = true := (Fast.chunk_eq 3 106 3).symm.trans (by decide +kernel)
private theorem w311At106Chunk04 : wChunk 3 106 4 = true := (Fast.chunk_eq 3 106 4).symm.trans (by decide +kernel)
private theorem w311At106 : (wTest 3) 106 = true := by
  change [0,1,2,3,4].all (wChunk 3 106) = true
  simp only [List.all_cons,List.all_nil,w311At106Chunk00,w311At106Chunk01,w311At106Chunk02,w311At106Chunk03,w311At106Chunk04,Bool.and_self]
private theorem w311At107Chunk00 : wChunk 3 107 0 = true := (Fast.chunk_eq 3 107 0).symm.trans (by decide +kernel)
private theorem w311At107Chunk01 : wChunk 3 107 1 = true := (Fast.chunk_eq 3 107 1).symm.trans (by decide +kernel)
private theorem w311At107Chunk02 : wChunk 3 107 2 = true := (Fast.chunk_eq 3 107 2).symm.trans (by decide +kernel)
private theorem w311At107Chunk03 : wChunk 3 107 3 = true := (Fast.chunk_eq 3 107 3).symm.trans (by decide +kernel)
private theorem w311At107Chunk04 : wChunk 3 107 4 = true := (Fast.chunk_eq 3 107 4).symm.trans (by decide +kernel)
private theorem w311At107 : (wTest 3) 107 = true := by
  change [0,1,2,3,4].all (wChunk 3 107) = true
  simp only [List.all_cons,List.all_nil,w311At107Chunk00,w311At107Chunk01,w311At107Chunk02,w311At107Chunk03,w311At107Chunk04,Bool.and_self]
theorem w311Pass : w311Ids.all (wTest 3) = true := by
  simp only [w311Ids,List.all_cons,List.all_nil,w311At099,w311At100,w311At101,w311At102,w311At103,w311At104,w311At105,w311At106,w311At107,Bool.and_self]

end Frankl.Certificate.Data
