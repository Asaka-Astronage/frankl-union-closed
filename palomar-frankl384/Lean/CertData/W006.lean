module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w006Ids : List ℕ := [54,55,56,57,58,59,60,61,62]
private theorem w006At054Chunk00 : wChunk 0 54 0 = true := (Fast.chunk_eq 0 54 0).symm.trans (by decide +kernel)
private theorem w006At054Chunk01 : wChunk 0 54 1 = true := (Fast.chunk_eq 0 54 1).symm.trans (by decide +kernel)
private theorem w006At054Chunk02 : wChunk 0 54 2 = true := (Fast.chunk_eq 0 54 2).symm.trans (by decide +kernel)
private theorem w006At054Chunk03 : wChunk 0 54 3 = true := (Fast.chunk_eq 0 54 3).symm.trans (by decide +kernel)
private theorem w006At054Chunk04 : wChunk 0 54 4 = true := (Fast.chunk_eq 0 54 4).symm.trans (by decide +kernel)
private theorem w006At054Chunk05 : wChunk 0 54 5 = true := (Fast.chunk_eq 0 54 5).symm.trans (by decide +kernel)
private theorem w006At054Chunk06 : wChunk 0 54 6 = true := (Fast.chunk_eq 0 54 6).symm.trans (by decide +kernel)
private theorem w006At054Chunk07 : wChunk 0 54 7 = true := (Fast.chunk_eq 0 54 7).symm.trans (by decide +kernel)
private theorem w006At054Chunk08 : wChunk 0 54 8 = true := (Fast.chunk_eq 0 54 8).symm.trans (by decide +kernel)
private theorem w006At054Chunk09 : wChunk 0 54 9 = true := (Fast.chunk_eq 0 54 9).symm.trans (by decide +kernel)
private theorem w006At054Chunk10 : wChunk 0 54 10 = true := (Fast.chunk_eq 0 54 10).symm.trans (by decide +kernel)
private theorem w006At054 : (wTest 0) 54 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 0 54) = true
  simp only [List.all_cons,List.all_nil,w006At054Chunk00,w006At054Chunk01,w006At054Chunk02,w006At054Chunk03,w006At054Chunk04,w006At054Chunk05,w006At054Chunk06,w006At054Chunk07,w006At054Chunk08,w006At054Chunk09,w006At054Chunk10,Bool.and_self]
private theorem w006At055Chunk00 : wChunk 0 55 0 = true := (Fast.chunk_eq 0 55 0).symm.trans (by decide +kernel)
private theorem w006At055Chunk01 : wChunk 0 55 1 = true := (Fast.chunk_eq 0 55 1).symm.trans (by decide +kernel)
private theorem w006At055Chunk02 : wChunk 0 55 2 = true := (Fast.chunk_eq 0 55 2).symm.trans (by decide +kernel)
private theorem w006At055Chunk03 : wChunk 0 55 3 = true := (Fast.chunk_eq 0 55 3).symm.trans (by decide +kernel)
private theorem w006At055Chunk04 : wChunk 0 55 4 = true := (Fast.chunk_eq 0 55 4).symm.trans (by decide +kernel)
private theorem w006At055Chunk05 : wChunk 0 55 5 = true := (Fast.chunk_eq 0 55 5).symm.trans (by decide +kernel)
private theorem w006At055Chunk06 : wChunk 0 55 6 = true := (Fast.chunk_eq 0 55 6).symm.trans (by decide +kernel)
private theorem w006At055Chunk07 : wChunk 0 55 7 = true := (Fast.chunk_eq 0 55 7).symm.trans (by decide +kernel)
private theorem w006At055Chunk08 : wChunk 0 55 8 = true := (Fast.chunk_eq 0 55 8).symm.trans (by decide +kernel)
private theorem w006At055Chunk09 : wChunk 0 55 9 = true := (Fast.chunk_eq 0 55 9).symm.trans (by decide +kernel)
private theorem w006At055Chunk10 : wChunk 0 55 10 = true := (Fast.chunk_eq 0 55 10).symm.trans (by decide +kernel)
private theorem w006At055 : (wTest 0) 55 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 0 55) = true
  simp only [List.all_cons,List.all_nil,w006At055Chunk00,w006At055Chunk01,w006At055Chunk02,w006At055Chunk03,w006At055Chunk04,w006At055Chunk05,w006At055Chunk06,w006At055Chunk07,w006At055Chunk08,w006At055Chunk09,w006At055Chunk10,Bool.and_self]
private theorem w006At056Chunk00 : wChunk 0 56 0 = true := (Fast.chunk_eq 0 56 0).symm.trans (by decide +kernel)
private theorem w006At056Chunk01 : wChunk 0 56 1 = true := (Fast.chunk_eq 0 56 1).symm.trans (by decide +kernel)
private theorem w006At056Chunk02 : wChunk 0 56 2 = true := (Fast.chunk_eq 0 56 2).symm.trans (by decide +kernel)
private theorem w006At056Chunk03 : wChunk 0 56 3 = true := (Fast.chunk_eq 0 56 3).symm.trans (by decide +kernel)
private theorem w006At056Chunk04 : wChunk 0 56 4 = true := (Fast.chunk_eq 0 56 4).symm.trans (by decide +kernel)
private theorem w006At056Chunk05 : wChunk 0 56 5 = true := (Fast.chunk_eq 0 56 5).symm.trans (by decide +kernel)
private theorem w006At056Chunk06 : wChunk 0 56 6 = true := (Fast.chunk_eq 0 56 6).symm.trans (by decide +kernel)
private theorem w006At056Chunk07 : wChunk 0 56 7 = true := (Fast.chunk_eq 0 56 7).symm.trans (by decide +kernel)
private theorem w006At056Chunk08 : wChunk 0 56 8 = true := (Fast.chunk_eq 0 56 8).symm.trans (by decide +kernel)
private theorem w006At056Chunk09 : wChunk 0 56 9 = true := (Fast.chunk_eq 0 56 9).symm.trans (by decide +kernel)
private theorem w006At056Chunk10 : wChunk 0 56 10 = true := (Fast.chunk_eq 0 56 10).symm.trans (by decide +kernel)
private theorem w006At056 : (wTest 0) 56 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 0 56) = true
  simp only [List.all_cons,List.all_nil,w006At056Chunk00,w006At056Chunk01,w006At056Chunk02,w006At056Chunk03,w006At056Chunk04,w006At056Chunk05,w006At056Chunk06,w006At056Chunk07,w006At056Chunk08,w006At056Chunk09,w006At056Chunk10,Bool.and_self]
private theorem w006At057Chunk00 : wChunk 0 57 0 = true := (Fast.chunk_eq 0 57 0).symm.trans (by decide +kernel)
private theorem w006At057Chunk01 : wChunk 0 57 1 = true := (Fast.chunk_eq 0 57 1).symm.trans (by decide +kernel)
private theorem w006At057Chunk02 : wChunk 0 57 2 = true := (Fast.chunk_eq 0 57 2).symm.trans (by decide +kernel)
private theorem w006At057Chunk03 : wChunk 0 57 3 = true := (Fast.chunk_eq 0 57 3).symm.trans (by decide +kernel)
private theorem w006At057Chunk04 : wChunk 0 57 4 = true := (Fast.chunk_eq 0 57 4).symm.trans (by decide +kernel)
private theorem w006At057Chunk05 : wChunk 0 57 5 = true := (Fast.chunk_eq 0 57 5).symm.trans (by decide +kernel)
private theorem w006At057Chunk06 : wChunk 0 57 6 = true := (Fast.chunk_eq 0 57 6).symm.trans (by decide +kernel)
private theorem w006At057Chunk07 : wChunk 0 57 7 = true := (Fast.chunk_eq 0 57 7).symm.trans (by decide +kernel)
private theorem w006At057Chunk08 : wChunk 0 57 8 = true := (Fast.chunk_eq 0 57 8).symm.trans (by decide +kernel)
private theorem w006At057Chunk09 : wChunk 0 57 9 = true := (Fast.chunk_eq 0 57 9).symm.trans (by decide +kernel)
private theorem w006At057Chunk10 : wChunk 0 57 10 = true := (Fast.chunk_eq 0 57 10).symm.trans (by decide +kernel)
private theorem w006At057 : (wTest 0) 57 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 0 57) = true
  simp only [List.all_cons,List.all_nil,w006At057Chunk00,w006At057Chunk01,w006At057Chunk02,w006At057Chunk03,w006At057Chunk04,w006At057Chunk05,w006At057Chunk06,w006At057Chunk07,w006At057Chunk08,w006At057Chunk09,w006At057Chunk10,Bool.and_self]
private theorem w006At058Chunk00 : wChunk 0 58 0 = true := (Fast.chunk_eq 0 58 0).symm.trans (by decide +kernel)
private theorem w006At058Chunk01 : wChunk 0 58 1 = true := (Fast.chunk_eq 0 58 1).symm.trans (by decide +kernel)
private theorem w006At058Chunk02 : wChunk 0 58 2 = true := (Fast.chunk_eq 0 58 2).symm.trans (by decide +kernel)
private theorem w006At058Chunk03 : wChunk 0 58 3 = true := (Fast.chunk_eq 0 58 3).symm.trans (by decide +kernel)
private theorem w006At058Chunk04 : wChunk 0 58 4 = true := (Fast.chunk_eq 0 58 4).symm.trans (by decide +kernel)
private theorem w006At058Chunk05 : wChunk 0 58 5 = true := (Fast.chunk_eq 0 58 5).symm.trans (by decide +kernel)
private theorem w006At058Chunk06 : wChunk 0 58 6 = true := (Fast.chunk_eq 0 58 6).symm.trans (by decide +kernel)
private theorem w006At058Chunk07 : wChunk 0 58 7 = true := (Fast.chunk_eq 0 58 7).symm.trans (by decide +kernel)
private theorem w006At058Chunk08 : wChunk 0 58 8 = true := (Fast.chunk_eq 0 58 8).symm.trans (by decide +kernel)
private theorem w006At058Chunk09 : wChunk 0 58 9 = true := (Fast.chunk_eq 0 58 9).symm.trans (by decide +kernel)
private theorem w006At058Chunk10 : wChunk 0 58 10 = true := (Fast.chunk_eq 0 58 10).symm.trans (by decide +kernel)
private theorem w006At058 : (wTest 0) 58 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 0 58) = true
  simp only [List.all_cons,List.all_nil,w006At058Chunk00,w006At058Chunk01,w006At058Chunk02,w006At058Chunk03,w006At058Chunk04,w006At058Chunk05,w006At058Chunk06,w006At058Chunk07,w006At058Chunk08,w006At058Chunk09,w006At058Chunk10,Bool.and_self]
private theorem w006At059Chunk00 : wChunk 0 59 0 = true := (Fast.chunk_eq 0 59 0).symm.trans (by decide +kernel)
private theorem w006At059Chunk01 : wChunk 0 59 1 = true := (Fast.chunk_eq 0 59 1).symm.trans (by decide +kernel)
private theorem w006At059Chunk02 : wChunk 0 59 2 = true := (Fast.chunk_eq 0 59 2).symm.trans (by decide +kernel)
private theorem w006At059Chunk03 : wChunk 0 59 3 = true := (Fast.chunk_eq 0 59 3).symm.trans (by decide +kernel)
private theorem w006At059Chunk04 : wChunk 0 59 4 = true := (Fast.chunk_eq 0 59 4).symm.trans (by decide +kernel)
private theorem w006At059Chunk05 : wChunk 0 59 5 = true := (Fast.chunk_eq 0 59 5).symm.trans (by decide +kernel)
private theorem w006At059Chunk06 : wChunk 0 59 6 = true := (Fast.chunk_eq 0 59 6).symm.trans (by decide +kernel)
private theorem w006At059Chunk07 : wChunk 0 59 7 = true := (Fast.chunk_eq 0 59 7).symm.trans (by decide +kernel)
private theorem w006At059Chunk08 : wChunk 0 59 8 = true := (Fast.chunk_eq 0 59 8).symm.trans (by decide +kernel)
private theorem w006At059Chunk09 : wChunk 0 59 9 = true := (Fast.chunk_eq 0 59 9).symm.trans (by decide +kernel)
private theorem w006At059Chunk10 : wChunk 0 59 10 = true := (Fast.chunk_eq 0 59 10).symm.trans (by decide +kernel)
private theorem w006At059 : (wTest 0) 59 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 0 59) = true
  simp only [List.all_cons,List.all_nil,w006At059Chunk00,w006At059Chunk01,w006At059Chunk02,w006At059Chunk03,w006At059Chunk04,w006At059Chunk05,w006At059Chunk06,w006At059Chunk07,w006At059Chunk08,w006At059Chunk09,w006At059Chunk10,Bool.and_self]
private theorem w006At060Chunk00 : wChunk 0 60 0 = true := (Fast.chunk_eq 0 60 0).symm.trans (by decide +kernel)
private theorem w006At060Chunk01 : wChunk 0 60 1 = true := (Fast.chunk_eq 0 60 1).symm.trans (by decide +kernel)
private theorem w006At060Chunk02 : wChunk 0 60 2 = true := (Fast.chunk_eq 0 60 2).symm.trans (by decide +kernel)
private theorem w006At060Chunk03 : wChunk 0 60 3 = true := (Fast.chunk_eq 0 60 3).symm.trans (by decide +kernel)
private theorem w006At060Chunk04 : wChunk 0 60 4 = true := (Fast.chunk_eq 0 60 4).symm.trans (by decide +kernel)
private theorem w006At060Chunk05 : wChunk 0 60 5 = true := (Fast.chunk_eq 0 60 5).symm.trans (by decide +kernel)
private theorem w006At060Chunk06 : wChunk 0 60 6 = true := (Fast.chunk_eq 0 60 6).symm.trans (by decide +kernel)
private theorem w006At060Chunk07 : wChunk 0 60 7 = true := (Fast.chunk_eq 0 60 7).symm.trans (by decide +kernel)
private theorem w006At060Chunk08 : wChunk 0 60 8 = true := (Fast.chunk_eq 0 60 8).symm.trans (by decide +kernel)
private theorem w006At060Chunk09 : wChunk 0 60 9 = true := (Fast.chunk_eq 0 60 9).symm.trans (by decide +kernel)
private theorem w006At060Chunk10 : wChunk 0 60 10 = true := (Fast.chunk_eq 0 60 10).symm.trans (by decide +kernel)
private theorem w006At060 : (wTest 0) 60 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 0 60) = true
  simp only [List.all_cons,List.all_nil,w006At060Chunk00,w006At060Chunk01,w006At060Chunk02,w006At060Chunk03,w006At060Chunk04,w006At060Chunk05,w006At060Chunk06,w006At060Chunk07,w006At060Chunk08,w006At060Chunk09,w006At060Chunk10,Bool.and_self]
private theorem w006At061Chunk00 : wChunk 0 61 0 = true := (Fast.chunk_eq 0 61 0).symm.trans (by decide +kernel)
private theorem w006At061Chunk01 : wChunk 0 61 1 = true := (Fast.chunk_eq 0 61 1).symm.trans (by decide +kernel)
private theorem w006At061Chunk02 : wChunk 0 61 2 = true := (Fast.chunk_eq 0 61 2).symm.trans (by decide +kernel)
private theorem w006At061Chunk03 : wChunk 0 61 3 = true := (Fast.chunk_eq 0 61 3).symm.trans (by decide +kernel)
private theorem w006At061Chunk04 : wChunk 0 61 4 = true := (Fast.chunk_eq 0 61 4).symm.trans (by decide +kernel)
private theorem w006At061Chunk05 : wChunk 0 61 5 = true := (Fast.chunk_eq 0 61 5).symm.trans (by decide +kernel)
private theorem w006At061Chunk06 : wChunk 0 61 6 = true := (Fast.chunk_eq 0 61 6).symm.trans (by decide +kernel)
private theorem w006At061Chunk07 : wChunk 0 61 7 = true := (Fast.chunk_eq 0 61 7).symm.trans (by decide +kernel)
private theorem w006At061Chunk08 : wChunk 0 61 8 = true := (Fast.chunk_eq 0 61 8).symm.trans (by decide +kernel)
private theorem w006At061Chunk09 : wChunk 0 61 9 = true := (Fast.chunk_eq 0 61 9).symm.trans (by decide +kernel)
private theorem w006At061 : (wTest 0) 61 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 61) = true
  simp only [List.all_cons,List.all_nil,w006At061Chunk00,w006At061Chunk01,w006At061Chunk02,w006At061Chunk03,w006At061Chunk04,w006At061Chunk05,w006At061Chunk06,w006At061Chunk07,w006At061Chunk08,w006At061Chunk09,Bool.and_self]
private theorem w006At062Chunk00 : wChunk 0 62 0 = true := (Fast.chunk_eq 0 62 0).symm.trans (by decide +kernel)
private theorem w006At062Chunk01 : wChunk 0 62 1 = true := (Fast.chunk_eq 0 62 1).symm.trans (by decide +kernel)
private theorem w006At062Chunk02 : wChunk 0 62 2 = true := (Fast.chunk_eq 0 62 2).symm.trans (by decide +kernel)
private theorem w006At062Chunk03 : wChunk 0 62 3 = true := (Fast.chunk_eq 0 62 3).symm.trans (by decide +kernel)
private theorem w006At062Chunk04 : wChunk 0 62 4 = true := (Fast.chunk_eq 0 62 4).symm.trans (by decide +kernel)
private theorem w006At062Chunk05 : wChunk 0 62 5 = true := (Fast.chunk_eq 0 62 5).symm.trans (by decide +kernel)
private theorem w006At062Chunk06 : wChunk 0 62 6 = true := (Fast.chunk_eq 0 62 6).symm.trans (by decide +kernel)
private theorem w006At062Chunk07 : wChunk 0 62 7 = true := (Fast.chunk_eq 0 62 7).symm.trans (by decide +kernel)
private theorem w006At062Chunk08 : wChunk 0 62 8 = true := (Fast.chunk_eq 0 62 8).symm.trans (by decide +kernel)
private theorem w006At062Chunk09 : wChunk 0 62 9 = true := (Fast.chunk_eq 0 62 9).symm.trans (by decide +kernel)
private theorem w006At062 : (wTest 0) 62 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 0 62) = true
  simp only [List.all_cons,List.all_nil,w006At062Chunk00,w006At062Chunk01,w006At062Chunk02,w006At062Chunk03,w006At062Chunk04,w006At062Chunk05,w006At062Chunk06,w006At062Chunk07,w006At062Chunk08,w006At062Chunk09,Bool.and_self]
theorem w006Pass : w006Ids.all (wTest 0) = true := by
  simp only [w006Ids,List.all_cons,List.all_nil,w006At054,w006At055,w006At056,w006At057,w006At058,w006At059,w006At060,w006At061,w006At062,Bool.and_self]

end Frankl.Certificate.Data
