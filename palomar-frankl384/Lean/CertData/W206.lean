module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w206Ids : List ℕ := [54,55,56,57,58,59,60,61,62]
private theorem w206At054Chunk00 : wChunk 2 54 0 = true := (Fast.chunk_eq 2 54 0).symm.trans (by decide +kernel)
private theorem w206At054Chunk01 : wChunk 2 54 1 = true := (Fast.chunk_eq 2 54 1).symm.trans (by decide +kernel)
private theorem w206At054Chunk02 : wChunk 2 54 2 = true := (Fast.chunk_eq 2 54 2).symm.trans (by decide +kernel)
private theorem w206At054Chunk03 : wChunk 2 54 3 = true := (Fast.chunk_eq 2 54 3).symm.trans (by decide +kernel)
private theorem w206At054Chunk04 : wChunk 2 54 4 = true := (Fast.chunk_eq 2 54 4).symm.trans (by decide +kernel)
private theorem w206At054Chunk05 : wChunk 2 54 5 = true := (Fast.chunk_eq 2 54 5).symm.trans (by decide +kernel)
private theorem w206At054Chunk06 : wChunk 2 54 6 = true := (Fast.chunk_eq 2 54 6).symm.trans (by decide +kernel)
private theorem w206At054Chunk07 : wChunk 2 54 7 = true := (Fast.chunk_eq 2 54 7).symm.trans (by decide +kernel)
private theorem w206At054Chunk08 : wChunk 2 54 8 = true := (Fast.chunk_eq 2 54 8).symm.trans (by decide +kernel)
private theorem w206At054Chunk09 : wChunk 2 54 9 = true := (Fast.chunk_eq 2 54 9).symm.trans (by decide +kernel)
private theorem w206At054Chunk10 : wChunk 2 54 10 = true := (Fast.chunk_eq 2 54 10).symm.trans (by decide +kernel)
private theorem w206At054 : (wTest 2) 54 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 2 54) = true
  simp only [List.all_cons,List.all_nil,w206At054Chunk00,w206At054Chunk01,w206At054Chunk02,w206At054Chunk03,w206At054Chunk04,w206At054Chunk05,w206At054Chunk06,w206At054Chunk07,w206At054Chunk08,w206At054Chunk09,w206At054Chunk10,Bool.and_self]
private theorem w206At055Chunk00 : wChunk 2 55 0 = true := (Fast.chunk_eq 2 55 0).symm.trans (by decide +kernel)
private theorem w206At055Chunk01 : wChunk 2 55 1 = true := (Fast.chunk_eq 2 55 1).symm.trans (by decide +kernel)
private theorem w206At055Chunk02 : wChunk 2 55 2 = true := (Fast.chunk_eq 2 55 2).symm.trans (by decide +kernel)
private theorem w206At055Chunk03 : wChunk 2 55 3 = true := (Fast.chunk_eq 2 55 3).symm.trans (by decide +kernel)
private theorem w206At055Chunk04 : wChunk 2 55 4 = true := (Fast.chunk_eq 2 55 4).symm.trans (by decide +kernel)
private theorem w206At055Chunk05 : wChunk 2 55 5 = true := (Fast.chunk_eq 2 55 5).symm.trans (by decide +kernel)
private theorem w206At055Chunk06 : wChunk 2 55 6 = true := (Fast.chunk_eq 2 55 6).symm.trans (by decide +kernel)
private theorem w206At055Chunk07 : wChunk 2 55 7 = true := (Fast.chunk_eq 2 55 7).symm.trans (by decide +kernel)
private theorem w206At055Chunk08 : wChunk 2 55 8 = true := (Fast.chunk_eq 2 55 8).symm.trans (by decide +kernel)
private theorem w206At055Chunk09 : wChunk 2 55 9 = true := (Fast.chunk_eq 2 55 9).symm.trans (by decide +kernel)
private theorem w206At055Chunk10 : wChunk 2 55 10 = true := (Fast.chunk_eq 2 55 10).symm.trans (by decide +kernel)
private theorem w206At055 : (wTest 2) 55 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 2 55) = true
  simp only [List.all_cons,List.all_nil,w206At055Chunk00,w206At055Chunk01,w206At055Chunk02,w206At055Chunk03,w206At055Chunk04,w206At055Chunk05,w206At055Chunk06,w206At055Chunk07,w206At055Chunk08,w206At055Chunk09,w206At055Chunk10,Bool.and_self]
private theorem w206At056Chunk00 : wChunk 2 56 0 = true := (Fast.chunk_eq 2 56 0).symm.trans (by decide +kernel)
private theorem w206At056Chunk01 : wChunk 2 56 1 = true := (Fast.chunk_eq 2 56 1).symm.trans (by decide +kernel)
private theorem w206At056Chunk02 : wChunk 2 56 2 = true := (Fast.chunk_eq 2 56 2).symm.trans (by decide +kernel)
private theorem w206At056Chunk03 : wChunk 2 56 3 = true := (Fast.chunk_eq 2 56 3).symm.trans (by decide +kernel)
private theorem w206At056Chunk04 : wChunk 2 56 4 = true := (Fast.chunk_eq 2 56 4).symm.trans (by decide +kernel)
private theorem w206At056Chunk05 : wChunk 2 56 5 = true := (Fast.chunk_eq 2 56 5).symm.trans (by decide +kernel)
private theorem w206At056Chunk06 : wChunk 2 56 6 = true := (Fast.chunk_eq 2 56 6).symm.trans (by decide +kernel)
private theorem w206At056Chunk07 : wChunk 2 56 7 = true := (Fast.chunk_eq 2 56 7).symm.trans (by decide +kernel)
private theorem w206At056Chunk08 : wChunk 2 56 8 = true := (Fast.chunk_eq 2 56 8).symm.trans (by decide +kernel)
private theorem w206At056Chunk09 : wChunk 2 56 9 = true := (Fast.chunk_eq 2 56 9).symm.trans (by decide +kernel)
private theorem w206At056Chunk10 : wChunk 2 56 10 = true := (Fast.chunk_eq 2 56 10).symm.trans (by decide +kernel)
private theorem w206At056 : (wTest 2) 56 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 2 56) = true
  simp only [List.all_cons,List.all_nil,w206At056Chunk00,w206At056Chunk01,w206At056Chunk02,w206At056Chunk03,w206At056Chunk04,w206At056Chunk05,w206At056Chunk06,w206At056Chunk07,w206At056Chunk08,w206At056Chunk09,w206At056Chunk10,Bool.and_self]
private theorem w206At057Chunk00 : wChunk 2 57 0 = true := (Fast.chunk_eq 2 57 0).symm.trans (by decide +kernel)
private theorem w206At057Chunk01 : wChunk 2 57 1 = true := (Fast.chunk_eq 2 57 1).symm.trans (by decide +kernel)
private theorem w206At057Chunk02 : wChunk 2 57 2 = true := (Fast.chunk_eq 2 57 2).symm.trans (by decide +kernel)
private theorem w206At057Chunk03 : wChunk 2 57 3 = true := (Fast.chunk_eq 2 57 3).symm.trans (by decide +kernel)
private theorem w206At057Chunk04 : wChunk 2 57 4 = true := (Fast.chunk_eq 2 57 4).symm.trans (by decide +kernel)
private theorem w206At057Chunk05 : wChunk 2 57 5 = true := (Fast.chunk_eq 2 57 5).symm.trans (by decide +kernel)
private theorem w206At057Chunk06 : wChunk 2 57 6 = true := (Fast.chunk_eq 2 57 6).symm.trans (by decide +kernel)
private theorem w206At057Chunk07 : wChunk 2 57 7 = true := (Fast.chunk_eq 2 57 7).symm.trans (by decide +kernel)
private theorem w206At057Chunk08 : wChunk 2 57 8 = true := (Fast.chunk_eq 2 57 8).symm.trans (by decide +kernel)
private theorem w206At057Chunk09 : wChunk 2 57 9 = true := (Fast.chunk_eq 2 57 9).symm.trans (by decide +kernel)
private theorem w206At057Chunk10 : wChunk 2 57 10 = true := (Fast.chunk_eq 2 57 10).symm.trans (by decide +kernel)
private theorem w206At057 : (wTest 2) 57 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 2 57) = true
  simp only [List.all_cons,List.all_nil,w206At057Chunk00,w206At057Chunk01,w206At057Chunk02,w206At057Chunk03,w206At057Chunk04,w206At057Chunk05,w206At057Chunk06,w206At057Chunk07,w206At057Chunk08,w206At057Chunk09,w206At057Chunk10,Bool.and_self]
private theorem w206At058Chunk00 : wChunk 2 58 0 = true := (Fast.chunk_eq 2 58 0).symm.trans (by decide +kernel)
private theorem w206At058Chunk01 : wChunk 2 58 1 = true := (Fast.chunk_eq 2 58 1).symm.trans (by decide +kernel)
private theorem w206At058Chunk02 : wChunk 2 58 2 = true := (Fast.chunk_eq 2 58 2).symm.trans (by decide +kernel)
private theorem w206At058Chunk03 : wChunk 2 58 3 = true := (Fast.chunk_eq 2 58 3).symm.trans (by decide +kernel)
private theorem w206At058Chunk04 : wChunk 2 58 4 = true := (Fast.chunk_eq 2 58 4).symm.trans (by decide +kernel)
private theorem w206At058Chunk05 : wChunk 2 58 5 = true := (Fast.chunk_eq 2 58 5).symm.trans (by decide +kernel)
private theorem w206At058Chunk06 : wChunk 2 58 6 = true := (Fast.chunk_eq 2 58 6).symm.trans (by decide +kernel)
private theorem w206At058Chunk07 : wChunk 2 58 7 = true := (Fast.chunk_eq 2 58 7).symm.trans (by decide +kernel)
private theorem w206At058Chunk08 : wChunk 2 58 8 = true := (Fast.chunk_eq 2 58 8).symm.trans (by decide +kernel)
private theorem w206At058Chunk09 : wChunk 2 58 9 = true := (Fast.chunk_eq 2 58 9).symm.trans (by decide +kernel)
private theorem w206At058Chunk10 : wChunk 2 58 10 = true := (Fast.chunk_eq 2 58 10).symm.trans (by decide +kernel)
private theorem w206At058 : (wTest 2) 58 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 2 58) = true
  simp only [List.all_cons,List.all_nil,w206At058Chunk00,w206At058Chunk01,w206At058Chunk02,w206At058Chunk03,w206At058Chunk04,w206At058Chunk05,w206At058Chunk06,w206At058Chunk07,w206At058Chunk08,w206At058Chunk09,w206At058Chunk10,Bool.and_self]
private theorem w206At059Chunk00 : wChunk 2 59 0 = true := (Fast.chunk_eq 2 59 0).symm.trans (by decide +kernel)
private theorem w206At059Chunk01 : wChunk 2 59 1 = true := (Fast.chunk_eq 2 59 1).symm.trans (by decide +kernel)
private theorem w206At059Chunk02 : wChunk 2 59 2 = true := (Fast.chunk_eq 2 59 2).symm.trans (by decide +kernel)
private theorem w206At059Chunk03 : wChunk 2 59 3 = true := (Fast.chunk_eq 2 59 3).symm.trans (by decide +kernel)
private theorem w206At059Chunk04 : wChunk 2 59 4 = true := (Fast.chunk_eq 2 59 4).symm.trans (by decide +kernel)
private theorem w206At059Chunk05 : wChunk 2 59 5 = true := (Fast.chunk_eq 2 59 5).symm.trans (by decide +kernel)
private theorem w206At059Chunk06 : wChunk 2 59 6 = true := (Fast.chunk_eq 2 59 6).symm.trans (by decide +kernel)
private theorem w206At059Chunk07 : wChunk 2 59 7 = true := (Fast.chunk_eq 2 59 7).symm.trans (by decide +kernel)
private theorem w206At059Chunk08 : wChunk 2 59 8 = true := (Fast.chunk_eq 2 59 8).symm.trans (by decide +kernel)
private theorem w206At059Chunk09 : wChunk 2 59 9 = true := (Fast.chunk_eq 2 59 9).symm.trans (by decide +kernel)
private theorem w206At059Chunk10 : wChunk 2 59 10 = true := (Fast.chunk_eq 2 59 10).symm.trans (by decide +kernel)
private theorem w206At059 : (wTest 2) 59 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 2 59) = true
  simp only [List.all_cons,List.all_nil,w206At059Chunk00,w206At059Chunk01,w206At059Chunk02,w206At059Chunk03,w206At059Chunk04,w206At059Chunk05,w206At059Chunk06,w206At059Chunk07,w206At059Chunk08,w206At059Chunk09,w206At059Chunk10,Bool.and_self]
private theorem w206At060Chunk00 : wChunk 2 60 0 = true := (Fast.chunk_eq 2 60 0).symm.trans (by decide +kernel)
private theorem w206At060Chunk01 : wChunk 2 60 1 = true := (Fast.chunk_eq 2 60 1).symm.trans (by decide +kernel)
private theorem w206At060Chunk02 : wChunk 2 60 2 = true := (Fast.chunk_eq 2 60 2).symm.trans (by decide +kernel)
private theorem w206At060Chunk03 : wChunk 2 60 3 = true := (Fast.chunk_eq 2 60 3).symm.trans (by decide +kernel)
private theorem w206At060Chunk04 : wChunk 2 60 4 = true := (Fast.chunk_eq 2 60 4).symm.trans (by decide +kernel)
private theorem w206At060Chunk05 : wChunk 2 60 5 = true := (Fast.chunk_eq 2 60 5).symm.trans (by decide +kernel)
private theorem w206At060Chunk06 : wChunk 2 60 6 = true := (Fast.chunk_eq 2 60 6).symm.trans (by decide +kernel)
private theorem w206At060Chunk07 : wChunk 2 60 7 = true := (Fast.chunk_eq 2 60 7).symm.trans (by decide +kernel)
private theorem w206At060Chunk08 : wChunk 2 60 8 = true := (Fast.chunk_eq 2 60 8).symm.trans (by decide +kernel)
private theorem w206At060Chunk09 : wChunk 2 60 9 = true := (Fast.chunk_eq 2 60 9).symm.trans (by decide +kernel)
private theorem w206At060Chunk10 : wChunk 2 60 10 = true := (Fast.chunk_eq 2 60 10).symm.trans (by decide +kernel)
private theorem w206At060 : (wTest 2) 60 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 2 60) = true
  simp only [List.all_cons,List.all_nil,w206At060Chunk00,w206At060Chunk01,w206At060Chunk02,w206At060Chunk03,w206At060Chunk04,w206At060Chunk05,w206At060Chunk06,w206At060Chunk07,w206At060Chunk08,w206At060Chunk09,w206At060Chunk10,Bool.and_self]
private theorem w206At061Chunk00 : wChunk 2 61 0 = true := (Fast.chunk_eq 2 61 0).symm.trans (by decide +kernel)
private theorem w206At061Chunk01 : wChunk 2 61 1 = true := (Fast.chunk_eq 2 61 1).symm.trans (by decide +kernel)
private theorem w206At061Chunk02 : wChunk 2 61 2 = true := (Fast.chunk_eq 2 61 2).symm.trans (by decide +kernel)
private theorem w206At061Chunk03 : wChunk 2 61 3 = true := (Fast.chunk_eq 2 61 3).symm.trans (by decide +kernel)
private theorem w206At061Chunk04 : wChunk 2 61 4 = true := (Fast.chunk_eq 2 61 4).symm.trans (by decide +kernel)
private theorem w206At061Chunk05 : wChunk 2 61 5 = true := (Fast.chunk_eq 2 61 5).symm.trans (by decide +kernel)
private theorem w206At061Chunk06 : wChunk 2 61 6 = true := (Fast.chunk_eq 2 61 6).symm.trans (by decide +kernel)
private theorem w206At061Chunk07 : wChunk 2 61 7 = true := (Fast.chunk_eq 2 61 7).symm.trans (by decide +kernel)
private theorem w206At061Chunk08 : wChunk 2 61 8 = true := (Fast.chunk_eq 2 61 8).symm.trans (by decide +kernel)
private theorem w206At061Chunk09 : wChunk 2 61 9 = true := (Fast.chunk_eq 2 61 9).symm.trans (by decide +kernel)
private theorem w206At061 : (wTest 2) 61 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 61) = true
  simp only [List.all_cons,List.all_nil,w206At061Chunk00,w206At061Chunk01,w206At061Chunk02,w206At061Chunk03,w206At061Chunk04,w206At061Chunk05,w206At061Chunk06,w206At061Chunk07,w206At061Chunk08,w206At061Chunk09,Bool.and_self]
private theorem w206At062Chunk00 : wChunk 2 62 0 = true := (Fast.chunk_eq 2 62 0).symm.trans (by decide +kernel)
private theorem w206At062Chunk01 : wChunk 2 62 1 = true := (Fast.chunk_eq 2 62 1).symm.trans (by decide +kernel)
private theorem w206At062Chunk02 : wChunk 2 62 2 = true := (Fast.chunk_eq 2 62 2).symm.trans (by decide +kernel)
private theorem w206At062Chunk03 : wChunk 2 62 3 = true := (Fast.chunk_eq 2 62 3).symm.trans (by decide +kernel)
private theorem w206At062Chunk04 : wChunk 2 62 4 = true := (Fast.chunk_eq 2 62 4).symm.trans (by decide +kernel)
private theorem w206At062Chunk05 : wChunk 2 62 5 = true := (Fast.chunk_eq 2 62 5).symm.trans (by decide +kernel)
private theorem w206At062Chunk06 : wChunk 2 62 6 = true := (Fast.chunk_eq 2 62 6).symm.trans (by decide +kernel)
private theorem w206At062Chunk07 : wChunk 2 62 7 = true := (Fast.chunk_eq 2 62 7).symm.trans (by decide +kernel)
private theorem w206At062Chunk08 : wChunk 2 62 8 = true := (Fast.chunk_eq 2 62 8).symm.trans (by decide +kernel)
private theorem w206At062Chunk09 : wChunk 2 62 9 = true := (Fast.chunk_eq 2 62 9).symm.trans (by decide +kernel)
private theorem w206At062 : (wTest 2) 62 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 2 62) = true
  simp only [List.all_cons,List.all_nil,w206At062Chunk00,w206At062Chunk01,w206At062Chunk02,w206At062Chunk03,w206At062Chunk04,w206At062Chunk05,w206At062Chunk06,w206At062Chunk07,w206At062Chunk08,w206At062Chunk09,Bool.and_self]
theorem w206Pass : w206Ids.all (wTest 2) = true := by
  simp only [w206Ids,List.all_cons,List.all_nil,w206At054,w206At055,w206At056,w206At057,w206At058,w206At059,w206At060,w206At061,w206At062,Bool.and_self]

end Frankl.Certificate.Data
