module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w105Ids : List ℕ := [45,46,47,48,49,50,51,52,53]
private theorem w105At045Chunk00 : wChunk 1 45 0 = true := (Fast.chunk_eq 1 45 0).symm.trans (by decide +kernel)
private theorem w105At045Chunk01 : wChunk 1 45 1 = true := (Fast.chunk_eq 1 45 1).symm.trans (by decide +kernel)
private theorem w105At045Chunk02 : wChunk 1 45 2 = true := (Fast.chunk_eq 1 45 2).symm.trans (by decide +kernel)
private theorem w105At045Chunk03 : wChunk 1 45 3 = true := (Fast.chunk_eq 1 45 3).symm.trans (by decide +kernel)
private theorem w105At045Chunk04 : wChunk 1 45 4 = true := (Fast.chunk_eq 1 45 4).symm.trans (by decide +kernel)
private theorem w105At045Chunk05 : wChunk 1 45 5 = true := (Fast.chunk_eq 1 45 5).symm.trans (by decide +kernel)
private theorem w105At045Chunk06 : wChunk 1 45 6 = true := (Fast.chunk_eq 1 45 6).symm.trans (by decide +kernel)
private theorem w105At045Chunk07 : wChunk 1 45 7 = true := (Fast.chunk_eq 1 45 7).symm.trans (by decide +kernel)
private theorem w105At045Chunk08 : wChunk 1 45 8 = true := (Fast.chunk_eq 1 45 8).symm.trans (by decide +kernel)
private theorem w105At045Chunk09 : wChunk 1 45 9 = true := (Fast.chunk_eq 1 45 9).symm.trans (by decide +kernel)
private theorem w105At045Chunk10 : wChunk 1 45 10 = true := (Fast.chunk_eq 1 45 10).symm.trans (by decide +kernel)
private theorem w105At045Chunk11 : wChunk 1 45 11 = true := (Fast.chunk_eq 1 45 11).symm.trans (by decide +kernel)
private theorem w105At045 : (wTest 1) 45 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 45) = true
  simp only [List.all_cons,List.all_nil,w105At045Chunk00,w105At045Chunk01,w105At045Chunk02,w105At045Chunk03,w105At045Chunk04,w105At045Chunk05,w105At045Chunk06,w105At045Chunk07,w105At045Chunk08,w105At045Chunk09,w105At045Chunk10,w105At045Chunk11,Bool.and_self]
private theorem w105At046Chunk00 : wChunk 1 46 0 = true := (Fast.chunk_eq 1 46 0).symm.trans (by decide +kernel)
private theorem w105At046Chunk01 : wChunk 1 46 1 = true := (Fast.chunk_eq 1 46 1).symm.trans (by decide +kernel)
private theorem w105At046Chunk02 : wChunk 1 46 2 = true := (Fast.chunk_eq 1 46 2).symm.trans (by decide +kernel)
private theorem w105At046Chunk03 : wChunk 1 46 3 = true := (Fast.chunk_eq 1 46 3).symm.trans (by decide +kernel)
private theorem w105At046Chunk04 : wChunk 1 46 4 = true := (Fast.chunk_eq 1 46 4).symm.trans (by decide +kernel)
private theorem w105At046Chunk05 : wChunk 1 46 5 = true := (Fast.chunk_eq 1 46 5).symm.trans (by decide +kernel)
private theorem w105At046Chunk06 : wChunk 1 46 6 = true := (Fast.chunk_eq 1 46 6).symm.trans (by decide +kernel)
private theorem w105At046Chunk07 : wChunk 1 46 7 = true := (Fast.chunk_eq 1 46 7).symm.trans (by decide +kernel)
private theorem w105At046Chunk08 : wChunk 1 46 8 = true := (Fast.chunk_eq 1 46 8).symm.trans (by decide +kernel)
private theorem w105At046Chunk09 : wChunk 1 46 9 = true := (Fast.chunk_eq 1 46 9).symm.trans (by decide +kernel)
private theorem w105At046Chunk10 : wChunk 1 46 10 = true := (Fast.chunk_eq 1 46 10).symm.trans (by decide +kernel)
private theorem w105At046Chunk11 : wChunk 1 46 11 = true := (Fast.chunk_eq 1 46 11).symm.trans (by decide +kernel)
private theorem w105At046 : (wTest 1) 46 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 46) = true
  simp only [List.all_cons,List.all_nil,w105At046Chunk00,w105At046Chunk01,w105At046Chunk02,w105At046Chunk03,w105At046Chunk04,w105At046Chunk05,w105At046Chunk06,w105At046Chunk07,w105At046Chunk08,w105At046Chunk09,w105At046Chunk10,w105At046Chunk11,Bool.and_self]
private theorem w105At047Chunk00 : wChunk 1 47 0 = true := (Fast.chunk_eq 1 47 0).symm.trans (by decide +kernel)
private theorem w105At047Chunk01 : wChunk 1 47 1 = true := (Fast.chunk_eq 1 47 1).symm.trans (by decide +kernel)
private theorem w105At047Chunk02 : wChunk 1 47 2 = true := (Fast.chunk_eq 1 47 2).symm.trans (by decide +kernel)
private theorem w105At047Chunk03 : wChunk 1 47 3 = true := (Fast.chunk_eq 1 47 3).symm.trans (by decide +kernel)
private theorem w105At047Chunk04 : wChunk 1 47 4 = true := (Fast.chunk_eq 1 47 4).symm.trans (by decide +kernel)
private theorem w105At047Chunk05 : wChunk 1 47 5 = true := (Fast.chunk_eq 1 47 5).symm.trans (by decide +kernel)
private theorem w105At047Chunk06 : wChunk 1 47 6 = true := (Fast.chunk_eq 1 47 6).symm.trans (by decide +kernel)
private theorem w105At047Chunk07 : wChunk 1 47 7 = true := (Fast.chunk_eq 1 47 7).symm.trans (by decide +kernel)
private theorem w105At047Chunk08 : wChunk 1 47 8 = true := (Fast.chunk_eq 1 47 8).symm.trans (by decide +kernel)
private theorem w105At047Chunk09 : wChunk 1 47 9 = true := (Fast.chunk_eq 1 47 9).symm.trans (by decide +kernel)
private theorem w105At047Chunk10 : wChunk 1 47 10 = true := (Fast.chunk_eq 1 47 10).symm.trans (by decide +kernel)
private theorem w105At047Chunk11 : wChunk 1 47 11 = true := (Fast.chunk_eq 1 47 11).symm.trans (by decide +kernel)
private theorem w105At047 : (wTest 1) 47 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 47) = true
  simp only [List.all_cons,List.all_nil,w105At047Chunk00,w105At047Chunk01,w105At047Chunk02,w105At047Chunk03,w105At047Chunk04,w105At047Chunk05,w105At047Chunk06,w105At047Chunk07,w105At047Chunk08,w105At047Chunk09,w105At047Chunk10,w105At047Chunk11,Bool.and_self]
private theorem w105At048Chunk00 : wChunk 1 48 0 = true := (Fast.chunk_eq 1 48 0).symm.trans (by decide +kernel)
private theorem w105At048Chunk01 : wChunk 1 48 1 = true := (Fast.chunk_eq 1 48 1).symm.trans (by decide +kernel)
private theorem w105At048Chunk02 : wChunk 1 48 2 = true := (Fast.chunk_eq 1 48 2).symm.trans (by decide +kernel)
private theorem w105At048Chunk03 : wChunk 1 48 3 = true := (Fast.chunk_eq 1 48 3).symm.trans (by decide +kernel)
private theorem w105At048Chunk04 : wChunk 1 48 4 = true := (Fast.chunk_eq 1 48 4).symm.trans (by decide +kernel)
private theorem w105At048Chunk05 : wChunk 1 48 5 = true := (Fast.chunk_eq 1 48 5).symm.trans (by decide +kernel)
private theorem w105At048Chunk06 : wChunk 1 48 6 = true := (Fast.chunk_eq 1 48 6).symm.trans (by decide +kernel)
private theorem w105At048Chunk07 : wChunk 1 48 7 = true := (Fast.chunk_eq 1 48 7).symm.trans (by decide +kernel)
private theorem w105At048Chunk08 : wChunk 1 48 8 = true := (Fast.chunk_eq 1 48 8).symm.trans (by decide +kernel)
private theorem w105At048Chunk09 : wChunk 1 48 9 = true := (Fast.chunk_eq 1 48 9).symm.trans (by decide +kernel)
private theorem w105At048Chunk10 : wChunk 1 48 10 = true := (Fast.chunk_eq 1 48 10).symm.trans (by decide +kernel)
private theorem w105At048Chunk11 : wChunk 1 48 11 = true := (Fast.chunk_eq 1 48 11).symm.trans (by decide +kernel)
private theorem w105At048 : (wTest 1) 48 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 48) = true
  simp only [List.all_cons,List.all_nil,w105At048Chunk00,w105At048Chunk01,w105At048Chunk02,w105At048Chunk03,w105At048Chunk04,w105At048Chunk05,w105At048Chunk06,w105At048Chunk07,w105At048Chunk08,w105At048Chunk09,w105At048Chunk10,w105At048Chunk11,Bool.and_self]
private theorem w105At049Chunk00 : wChunk 1 49 0 = true := (Fast.chunk_eq 1 49 0).symm.trans (by decide +kernel)
private theorem w105At049Chunk01 : wChunk 1 49 1 = true := (Fast.chunk_eq 1 49 1).symm.trans (by decide +kernel)
private theorem w105At049Chunk02 : wChunk 1 49 2 = true := (Fast.chunk_eq 1 49 2).symm.trans (by decide +kernel)
private theorem w105At049Chunk03 : wChunk 1 49 3 = true := (Fast.chunk_eq 1 49 3).symm.trans (by decide +kernel)
private theorem w105At049Chunk04 : wChunk 1 49 4 = true := (Fast.chunk_eq 1 49 4).symm.trans (by decide +kernel)
private theorem w105At049Chunk05 : wChunk 1 49 5 = true := (Fast.chunk_eq 1 49 5).symm.trans (by decide +kernel)
private theorem w105At049Chunk06 : wChunk 1 49 6 = true := (Fast.chunk_eq 1 49 6).symm.trans (by decide +kernel)
private theorem w105At049Chunk07 : wChunk 1 49 7 = true := (Fast.chunk_eq 1 49 7).symm.trans (by decide +kernel)
private theorem w105At049Chunk08 : wChunk 1 49 8 = true := (Fast.chunk_eq 1 49 8).symm.trans (by decide +kernel)
private theorem w105At049Chunk09 : wChunk 1 49 9 = true := (Fast.chunk_eq 1 49 9).symm.trans (by decide +kernel)
private theorem w105At049Chunk10 : wChunk 1 49 10 = true := (Fast.chunk_eq 1 49 10).symm.trans (by decide +kernel)
private theorem w105At049Chunk11 : wChunk 1 49 11 = true := (Fast.chunk_eq 1 49 11).symm.trans (by decide +kernel)
private theorem w105At049 : (wTest 1) 49 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 49) = true
  simp only [List.all_cons,List.all_nil,w105At049Chunk00,w105At049Chunk01,w105At049Chunk02,w105At049Chunk03,w105At049Chunk04,w105At049Chunk05,w105At049Chunk06,w105At049Chunk07,w105At049Chunk08,w105At049Chunk09,w105At049Chunk10,w105At049Chunk11,Bool.and_self]
private theorem w105At050Chunk00 : wChunk 1 50 0 = true := (Fast.chunk_eq 1 50 0).symm.trans (by decide +kernel)
private theorem w105At050Chunk01 : wChunk 1 50 1 = true := (Fast.chunk_eq 1 50 1).symm.trans (by decide +kernel)
private theorem w105At050Chunk02 : wChunk 1 50 2 = true := (Fast.chunk_eq 1 50 2).symm.trans (by decide +kernel)
private theorem w105At050Chunk03 : wChunk 1 50 3 = true := (Fast.chunk_eq 1 50 3).symm.trans (by decide +kernel)
private theorem w105At050Chunk04 : wChunk 1 50 4 = true := (Fast.chunk_eq 1 50 4).symm.trans (by decide +kernel)
private theorem w105At050Chunk05 : wChunk 1 50 5 = true := (Fast.chunk_eq 1 50 5).symm.trans (by decide +kernel)
private theorem w105At050Chunk06 : wChunk 1 50 6 = true := (Fast.chunk_eq 1 50 6).symm.trans (by decide +kernel)
private theorem w105At050Chunk07 : wChunk 1 50 7 = true := (Fast.chunk_eq 1 50 7).symm.trans (by decide +kernel)
private theorem w105At050Chunk08 : wChunk 1 50 8 = true := (Fast.chunk_eq 1 50 8).symm.trans (by decide +kernel)
private theorem w105At050Chunk09 : wChunk 1 50 9 = true := (Fast.chunk_eq 1 50 9).symm.trans (by decide +kernel)
private theorem w105At050Chunk10 : wChunk 1 50 10 = true := (Fast.chunk_eq 1 50 10).symm.trans (by decide +kernel)
private theorem w105At050Chunk11 : wChunk 1 50 11 = true := (Fast.chunk_eq 1 50 11).symm.trans (by decide +kernel)
private theorem w105At050 : (wTest 1) 50 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 50) = true
  simp only [List.all_cons,List.all_nil,w105At050Chunk00,w105At050Chunk01,w105At050Chunk02,w105At050Chunk03,w105At050Chunk04,w105At050Chunk05,w105At050Chunk06,w105At050Chunk07,w105At050Chunk08,w105At050Chunk09,w105At050Chunk10,w105At050Chunk11,Bool.and_self]
private theorem w105At051Chunk00 : wChunk 1 51 0 = true := (Fast.chunk_eq 1 51 0).symm.trans (by decide +kernel)
private theorem w105At051Chunk01 : wChunk 1 51 1 = true := (Fast.chunk_eq 1 51 1).symm.trans (by decide +kernel)
private theorem w105At051Chunk02 : wChunk 1 51 2 = true := (Fast.chunk_eq 1 51 2).symm.trans (by decide +kernel)
private theorem w105At051Chunk03 : wChunk 1 51 3 = true := (Fast.chunk_eq 1 51 3).symm.trans (by decide +kernel)
private theorem w105At051Chunk04 : wChunk 1 51 4 = true := (Fast.chunk_eq 1 51 4).symm.trans (by decide +kernel)
private theorem w105At051Chunk05 : wChunk 1 51 5 = true := (Fast.chunk_eq 1 51 5).symm.trans (by decide +kernel)
private theorem w105At051Chunk06 : wChunk 1 51 6 = true := (Fast.chunk_eq 1 51 6).symm.trans (by decide +kernel)
private theorem w105At051Chunk07 : wChunk 1 51 7 = true := (Fast.chunk_eq 1 51 7).symm.trans (by decide +kernel)
private theorem w105At051Chunk08 : wChunk 1 51 8 = true := (Fast.chunk_eq 1 51 8).symm.trans (by decide +kernel)
private theorem w105At051Chunk09 : wChunk 1 51 9 = true := (Fast.chunk_eq 1 51 9).symm.trans (by decide +kernel)
private theorem w105At051Chunk10 : wChunk 1 51 10 = true := (Fast.chunk_eq 1 51 10).symm.trans (by decide +kernel)
private theorem w105At051Chunk11 : wChunk 1 51 11 = true := (Fast.chunk_eq 1 51 11).symm.trans (by decide +kernel)
private theorem w105At051 : (wTest 1) 51 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 51) = true
  simp only [List.all_cons,List.all_nil,w105At051Chunk00,w105At051Chunk01,w105At051Chunk02,w105At051Chunk03,w105At051Chunk04,w105At051Chunk05,w105At051Chunk06,w105At051Chunk07,w105At051Chunk08,w105At051Chunk09,w105At051Chunk10,w105At051Chunk11,Bool.and_self]
private theorem w105At052Chunk00 : wChunk 1 52 0 = true := (Fast.chunk_eq 1 52 0).symm.trans (by decide +kernel)
private theorem w105At052Chunk01 : wChunk 1 52 1 = true := (Fast.chunk_eq 1 52 1).symm.trans (by decide +kernel)
private theorem w105At052Chunk02 : wChunk 1 52 2 = true := (Fast.chunk_eq 1 52 2).symm.trans (by decide +kernel)
private theorem w105At052Chunk03 : wChunk 1 52 3 = true := (Fast.chunk_eq 1 52 3).symm.trans (by decide +kernel)
private theorem w105At052Chunk04 : wChunk 1 52 4 = true := (Fast.chunk_eq 1 52 4).symm.trans (by decide +kernel)
private theorem w105At052Chunk05 : wChunk 1 52 5 = true := (Fast.chunk_eq 1 52 5).symm.trans (by decide +kernel)
private theorem w105At052Chunk06 : wChunk 1 52 6 = true := (Fast.chunk_eq 1 52 6).symm.trans (by decide +kernel)
private theorem w105At052Chunk07 : wChunk 1 52 7 = true := (Fast.chunk_eq 1 52 7).symm.trans (by decide +kernel)
private theorem w105At052Chunk08 : wChunk 1 52 8 = true := (Fast.chunk_eq 1 52 8).symm.trans (by decide +kernel)
private theorem w105At052Chunk09 : wChunk 1 52 9 = true := (Fast.chunk_eq 1 52 9).symm.trans (by decide +kernel)
private theorem w105At052Chunk10 : wChunk 1 52 10 = true := (Fast.chunk_eq 1 52 10).symm.trans (by decide +kernel)
private theorem w105At052Chunk11 : wChunk 1 52 11 = true := (Fast.chunk_eq 1 52 11).symm.trans (by decide +kernel)
private theorem w105At052 : (wTest 1) 52 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all (wChunk 1 52) = true
  simp only [List.all_cons,List.all_nil,w105At052Chunk00,w105At052Chunk01,w105At052Chunk02,w105At052Chunk03,w105At052Chunk04,w105At052Chunk05,w105At052Chunk06,w105At052Chunk07,w105At052Chunk08,w105At052Chunk09,w105At052Chunk10,w105At052Chunk11,Bool.and_self]
private theorem w105At053Chunk00 : wChunk 1 53 0 = true := (Fast.chunk_eq 1 53 0).symm.trans (by decide +kernel)
private theorem w105At053Chunk01 : wChunk 1 53 1 = true := (Fast.chunk_eq 1 53 1).symm.trans (by decide +kernel)
private theorem w105At053Chunk02 : wChunk 1 53 2 = true := (Fast.chunk_eq 1 53 2).symm.trans (by decide +kernel)
private theorem w105At053Chunk03 : wChunk 1 53 3 = true := (Fast.chunk_eq 1 53 3).symm.trans (by decide +kernel)
private theorem w105At053Chunk04 : wChunk 1 53 4 = true := (Fast.chunk_eq 1 53 4).symm.trans (by decide +kernel)
private theorem w105At053Chunk05 : wChunk 1 53 5 = true := (Fast.chunk_eq 1 53 5).symm.trans (by decide +kernel)
private theorem w105At053Chunk06 : wChunk 1 53 6 = true := (Fast.chunk_eq 1 53 6).symm.trans (by decide +kernel)
private theorem w105At053Chunk07 : wChunk 1 53 7 = true := (Fast.chunk_eq 1 53 7).symm.trans (by decide +kernel)
private theorem w105At053Chunk08 : wChunk 1 53 8 = true := (Fast.chunk_eq 1 53 8).symm.trans (by decide +kernel)
private theorem w105At053Chunk09 : wChunk 1 53 9 = true := (Fast.chunk_eq 1 53 9).symm.trans (by decide +kernel)
private theorem w105At053Chunk10 : wChunk 1 53 10 = true := (Fast.chunk_eq 1 53 10).symm.trans (by decide +kernel)
private theorem w105At053 : (wTest 1) 53 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 53) = true
  simp only [List.all_cons,List.all_nil,w105At053Chunk00,w105At053Chunk01,w105At053Chunk02,w105At053Chunk03,w105At053Chunk04,w105At053Chunk05,w105At053Chunk06,w105At053Chunk07,w105At053Chunk08,w105At053Chunk09,w105At053Chunk10,Bool.and_self]
theorem w105Pass : w105Ids.all (wTest 1) = true := by
  simp only [w105Ids,List.all_cons,List.all_nil,w105At045,w105At046,w105At047,w105At048,w105At049,w105At050,w105At051,w105At052,w105At053,Bool.and_self]

end Frankl.Certificate.Data
