module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w106Ids : List ℕ := [54,55,56,57,58,59,60,61,62]
private theorem w106At054Chunk00 : wChunk 1 54 0 = true := (Fast.chunk_eq 1 54 0).symm.trans (by decide +kernel)
private theorem w106At054Chunk01 : wChunk 1 54 1 = true := (Fast.chunk_eq 1 54 1).symm.trans (by decide +kernel)
private theorem w106At054Chunk02 : wChunk 1 54 2 = true := (Fast.chunk_eq 1 54 2).symm.trans (by decide +kernel)
private theorem w106At054Chunk03 : wChunk 1 54 3 = true := (Fast.chunk_eq 1 54 3).symm.trans (by decide +kernel)
private theorem w106At054Chunk04 : wChunk 1 54 4 = true := (Fast.chunk_eq 1 54 4).symm.trans (by decide +kernel)
private theorem w106At054Chunk05 : wChunk 1 54 5 = true := (Fast.chunk_eq 1 54 5).symm.trans (by decide +kernel)
private theorem w106At054Chunk06 : wChunk 1 54 6 = true := (Fast.chunk_eq 1 54 6).symm.trans (by decide +kernel)
private theorem w106At054Chunk07 : wChunk 1 54 7 = true := (Fast.chunk_eq 1 54 7).symm.trans (by decide +kernel)
private theorem w106At054Chunk08 : wChunk 1 54 8 = true := (Fast.chunk_eq 1 54 8).symm.trans (by decide +kernel)
private theorem w106At054Chunk09 : wChunk 1 54 9 = true := (Fast.chunk_eq 1 54 9).symm.trans (by decide +kernel)
private theorem w106At054Chunk10 : wChunk 1 54 10 = true := (Fast.chunk_eq 1 54 10).symm.trans (by decide +kernel)
private theorem w106At054 : (wTest 1) 54 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 54) = true
  simp only [List.all_cons,List.all_nil,w106At054Chunk00,w106At054Chunk01,w106At054Chunk02,w106At054Chunk03,w106At054Chunk04,w106At054Chunk05,w106At054Chunk06,w106At054Chunk07,w106At054Chunk08,w106At054Chunk09,w106At054Chunk10,Bool.and_self]
private theorem w106At055Chunk00 : wChunk 1 55 0 = true := (Fast.chunk_eq 1 55 0).symm.trans (by decide +kernel)
private theorem w106At055Chunk01 : wChunk 1 55 1 = true := (Fast.chunk_eq 1 55 1).symm.trans (by decide +kernel)
private theorem w106At055Chunk02 : wChunk 1 55 2 = true := (Fast.chunk_eq 1 55 2).symm.trans (by decide +kernel)
private theorem w106At055Chunk03 : wChunk 1 55 3 = true := (Fast.chunk_eq 1 55 3).symm.trans (by decide +kernel)
private theorem w106At055Chunk04 : wChunk 1 55 4 = true := (Fast.chunk_eq 1 55 4).symm.trans (by decide +kernel)
private theorem w106At055Chunk05 : wChunk 1 55 5 = true := (Fast.chunk_eq 1 55 5).symm.trans (by decide +kernel)
private theorem w106At055Chunk06 : wChunk 1 55 6 = true := (Fast.chunk_eq 1 55 6).symm.trans (by decide +kernel)
private theorem w106At055Chunk07 : wChunk 1 55 7 = true := (Fast.chunk_eq 1 55 7).symm.trans (by decide +kernel)
private theorem w106At055Chunk08 : wChunk 1 55 8 = true := (Fast.chunk_eq 1 55 8).symm.trans (by decide +kernel)
private theorem w106At055Chunk09 : wChunk 1 55 9 = true := (Fast.chunk_eq 1 55 9).symm.trans (by decide +kernel)
private theorem w106At055Chunk10 : wChunk 1 55 10 = true := (Fast.chunk_eq 1 55 10).symm.trans (by decide +kernel)
private theorem w106At055 : (wTest 1) 55 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 55) = true
  simp only [List.all_cons,List.all_nil,w106At055Chunk00,w106At055Chunk01,w106At055Chunk02,w106At055Chunk03,w106At055Chunk04,w106At055Chunk05,w106At055Chunk06,w106At055Chunk07,w106At055Chunk08,w106At055Chunk09,w106At055Chunk10,Bool.and_self]
private theorem w106At056Chunk00 : wChunk 1 56 0 = true := (Fast.chunk_eq 1 56 0).symm.trans (by decide +kernel)
private theorem w106At056Chunk01 : wChunk 1 56 1 = true := (Fast.chunk_eq 1 56 1).symm.trans (by decide +kernel)
private theorem w106At056Chunk02 : wChunk 1 56 2 = true := (Fast.chunk_eq 1 56 2).symm.trans (by decide +kernel)
private theorem w106At056Chunk03 : wChunk 1 56 3 = true := (Fast.chunk_eq 1 56 3).symm.trans (by decide +kernel)
private theorem w106At056Chunk04 : wChunk 1 56 4 = true := (Fast.chunk_eq 1 56 4).symm.trans (by decide +kernel)
private theorem w106At056Chunk05 : wChunk 1 56 5 = true := (Fast.chunk_eq 1 56 5).symm.trans (by decide +kernel)
private theorem w106At056Chunk06 : wChunk 1 56 6 = true := (Fast.chunk_eq 1 56 6).symm.trans (by decide +kernel)
private theorem w106At056Chunk07 : wChunk 1 56 7 = true := (Fast.chunk_eq 1 56 7).symm.trans (by decide +kernel)
private theorem w106At056Chunk08 : wChunk 1 56 8 = true := (Fast.chunk_eq 1 56 8).symm.trans (by decide +kernel)
private theorem w106At056Chunk09 : wChunk 1 56 9 = true := (Fast.chunk_eq 1 56 9).symm.trans (by decide +kernel)
private theorem w106At056Chunk10 : wChunk 1 56 10 = true := (Fast.chunk_eq 1 56 10).symm.trans (by decide +kernel)
private theorem w106At056 : (wTest 1) 56 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 56) = true
  simp only [List.all_cons,List.all_nil,w106At056Chunk00,w106At056Chunk01,w106At056Chunk02,w106At056Chunk03,w106At056Chunk04,w106At056Chunk05,w106At056Chunk06,w106At056Chunk07,w106At056Chunk08,w106At056Chunk09,w106At056Chunk10,Bool.and_self]
private theorem w106At057Chunk00 : wChunk 1 57 0 = true := (Fast.chunk_eq 1 57 0).symm.trans (by decide +kernel)
private theorem w106At057Chunk01 : wChunk 1 57 1 = true := (Fast.chunk_eq 1 57 1).symm.trans (by decide +kernel)
private theorem w106At057Chunk02 : wChunk 1 57 2 = true := (Fast.chunk_eq 1 57 2).symm.trans (by decide +kernel)
private theorem w106At057Chunk03 : wChunk 1 57 3 = true := (Fast.chunk_eq 1 57 3).symm.trans (by decide +kernel)
private theorem w106At057Chunk04 : wChunk 1 57 4 = true := (Fast.chunk_eq 1 57 4).symm.trans (by decide +kernel)
private theorem w106At057Chunk05 : wChunk 1 57 5 = true := (Fast.chunk_eq 1 57 5).symm.trans (by decide +kernel)
private theorem w106At057Chunk06 : wChunk 1 57 6 = true := (Fast.chunk_eq 1 57 6).symm.trans (by decide +kernel)
private theorem w106At057Chunk07 : wChunk 1 57 7 = true := (Fast.chunk_eq 1 57 7).symm.trans (by decide +kernel)
private theorem w106At057Chunk08 : wChunk 1 57 8 = true := (Fast.chunk_eq 1 57 8).symm.trans (by decide +kernel)
private theorem w106At057Chunk09 : wChunk 1 57 9 = true := (Fast.chunk_eq 1 57 9).symm.trans (by decide +kernel)
private theorem w106At057Chunk10 : wChunk 1 57 10 = true := (Fast.chunk_eq 1 57 10).symm.trans (by decide +kernel)
private theorem w106At057 : (wTest 1) 57 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 57) = true
  simp only [List.all_cons,List.all_nil,w106At057Chunk00,w106At057Chunk01,w106At057Chunk02,w106At057Chunk03,w106At057Chunk04,w106At057Chunk05,w106At057Chunk06,w106At057Chunk07,w106At057Chunk08,w106At057Chunk09,w106At057Chunk10,Bool.and_self]
private theorem w106At058Chunk00 : wChunk 1 58 0 = true := (Fast.chunk_eq 1 58 0).symm.trans (by decide +kernel)
private theorem w106At058Chunk01 : wChunk 1 58 1 = true := (Fast.chunk_eq 1 58 1).symm.trans (by decide +kernel)
private theorem w106At058Chunk02 : wChunk 1 58 2 = true := (Fast.chunk_eq 1 58 2).symm.trans (by decide +kernel)
private theorem w106At058Chunk03 : wChunk 1 58 3 = true := (Fast.chunk_eq 1 58 3).symm.trans (by decide +kernel)
private theorem w106At058Chunk04 : wChunk 1 58 4 = true := (Fast.chunk_eq 1 58 4).symm.trans (by decide +kernel)
private theorem w106At058Chunk05 : wChunk 1 58 5 = true := (Fast.chunk_eq 1 58 5).symm.trans (by decide +kernel)
private theorem w106At058Chunk06 : wChunk 1 58 6 = true := (Fast.chunk_eq 1 58 6).symm.trans (by decide +kernel)
private theorem w106At058Chunk07 : wChunk 1 58 7 = true := (Fast.chunk_eq 1 58 7).symm.trans (by decide +kernel)
private theorem w106At058Chunk08 : wChunk 1 58 8 = true := (Fast.chunk_eq 1 58 8).symm.trans (by decide +kernel)
private theorem w106At058Chunk09 : wChunk 1 58 9 = true := (Fast.chunk_eq 1 58 9).symm.trans (by decide +kernel)
private theorem w106At058Chunk10 : wChunk 1 58 10 = true := (Fast.chunk_eq 1 58 10).symm.trans (by decide +kernel)
private theorem w106At058 : (wTest 1) 58 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 58) = true
  simp only [List.all_cons,List.all_nil,w106At058Chunk00,w106At058Chunk01,w106At058Chunk02,w106At058Chunk03,w106At058Chunk04,w106At058Chunk05,w106At058Chunk06,w106At058Chunk07,w106At058Chunk08,w106At058Chunk09,w106At058Chunk10,Bool.and_self]
private theorem w106At059Chunk00 : wChunk 1 59 0 = true := (Fast.chunk_eq 1 59 0).symm.trans (by decide +kernel)
private theorem w106At059Chunk01 : wChunk 1 59 1 = true := (Fast.chunk_eq 1 59 1).symm.trans (by decide +kernel)
private theorem w106At059Chunk02 : wChunk 1 59 2 = true := (Fast.chunk_eq 1 59 2).symm.trans (by decide +kernel)
private theorem w106At059Chunk03 : wChunk 1 59 3 = true := (Fast.chunk_eq 1 59 3).symm.trans (by decide +kernel)
private theorem w106At059Chunk04 : wChunk 1 59 4 = true := (Fast.chunk_eq 1 59 4).symm.trans (by decide +kernel)
private theorem w106At059Chunk05 : wChunk 1 59 5 = true := (Fast.chunk_eq 1 59 5).symm.trans (by decide +kernel)
private theorem w106At059Chunk06 : wChunk 1 59 6 = true := (Fast.chunk_eq 1 59 6).symm.trans (by decide +kernel)
private theorem w106At059Chunk07 : wChunk 1 59 7 = true := (Fast.chunk_eq 1 59 7).symm.trans (by decide +kernel)
private theorem w106At059Chunk08 : wChunk 1 59 8 = true := (Fast.chunk_eq 1 59 8).symm.trans (by decide +kernel)
private theorem w106At059Chunk09 : wChunk 1 59 9 = true := (Fast.chunk_eq 1 59 9).symm.trans (by decide +kernel)
private theorem w106At059Chunk10 : wChunk 1 59 10 = true := (Fast.chunk_eq 1 59 10).symm.trans (by decide +kernel)
private theorem w106At059 : (wTest 1) 59 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 59) = true
  simp only [List.all_cons,List.all_nil,w106At059Chunk00,w106At059Chunk01,w106At059Chunk02,w106At059Chunk03,w106At059Chunk04,w106At059Chunk05,w106At059Chunk06,w106At059Chunk07,w106At059Chunk08,w106At059Chunk09,w106At059Chunk10,Bool.and_self]
private theorem w106At060Chunk00 : wChunk 1 60 0 = true := (Fast.chunk_eq 1 60 0).symm.trans (by decide +kernel)
private theorem w106At060Chunk01 : wChunk 1 60 1 = true := (Fast.chunk_eq 1 60 1).symm.trans (by decide +kernel)
private theorem w106At060Chunk02 : wChunk 1 60 2 = true := (Fast.chunk_eq 1 60 2).symm.trans (by decide +kernel)
private theorem w106At060Chunk03 : wChunk 1 60 3 = true := (Fast.chunk_eq 1 60 3).symm.trans (by decide +kernel)
private theorem w106At060Chunk04 : wChunk 1 60 4 = true := (Fast.chunk_eq 1 60 4).symm.trans (by decide +kernel)
private theorem w106At060Chunk05 : wChunk 1 60 5 = true := (Fast.chunk_eq 1 60 5).symm.trans (by decide +kernel)
private theorem w106At060Chunk06 : wChunk 1 60 6 = true := (Fast.chunk_eq 1 60 6).symm.trans (by decide +kernel)
private theorem w106At060Chunk07 : wChunk 1 60 7 = true := (Fast.chunk_eq 1 60 7).symm.trans (by decide +kernel)
private theorem w106At060Chunk08 : wChunk 1 60 8 = true := (Fast.chunk_eq 1 60 8).symm.trans (by decide +kernel)
private theorem w106At060Chunk09 : wChunk 1 60 9 = true := (Fast.chunk_eq 1 60 9).symm.trans (by decide +kernel)
private theorem w106At060Chunk10 : wChunk 1 60 10 = true := (Fast.chunk_eq 1 60 10).symm.trans (by decide +kernel)
private theorem w106At060 : (wTest 1) 60 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 1 60) = true
  simp only [List.all_cons,List.all_nil,w106At060Chunk00,w106At060Chunk01,w106At060Chunk02,w106At060Chunk03,w106At060Chunk04,w106At060Chunk05,w106At060Chunk06,w106At060Chunk07,w106At060Chunk08,w106At060Chunk09,w106At060Chunk10,Bool.and_self]
private theorem w106At061Chunk00 : wChunk 1 61 0 = true := (Fast.chunk_eq 1 61 0).symm.trans (by decide +kernel)
private theorem w106At061Chunk01 : wChunk 1 61 1 = true := (Fast.chunk_eq 1 61 1).symm.trans (by decide +kernel)
private theorem w106At061Chunk02 : wChunk 1 61 2 = true := (Fast.chunk_eq 1 61 2).symm.trans (by decide +kernel)
private theorem w106At061Chunk03 : wChunk 1 61 3 = true := (Fast.chunk_eq 1 61 3).symm.trans (by decide +kernel)
private theorem w106At061Chunk04 : wChunk 1 61 4 = true := (Fast.chunk_eq 1 61 4).symm.trans (by decide +kernel)
private theorem w106At061Chunk05 : wChunk 1 61 5 = true := (Fast.chunk_eq 1 61 5).symm.trans (by decide +kernel)
private theorem w106At061Chunk06 : wChunk 1 61 6 = true := (Fast.chunk_eq 1 61 6).symm.trans (by decide +kernel)
private theorem w106At061Chunk07 : wChunk 1 61 7 = true := (Fast.chunk_eq 1 61 7).symm.trans (by decide +kernel)
private theorem w106At061Chunk08 : wChunk 1 61 8 = true := (Fast.chunk_eq 1 61 8).symm.trans (by decide +kernel)
private theorem w106At061Chunk09 : wChunk 1 61 9 = true := (Fast.chunk_eq 1 61 9).symm.trans (by decide +kernel)
private theorem w106At061 : (wTest 1) 61 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 61) = true
  simp only [List.all_cons,List.all_nil,w106At061Chunk00,w106At061Chunk01,w106At061Chunk02,w106At061Chunk03,w106At061Chunk04,w106At061Chunk05,w106At061Chunk06,w106At061Chunk07,w106At061Chunk08,w106At061Chunk09,Bool.and_self]
private theorem w106At062Chunk00 : wChunk 1 62 0 = true := (Fast.chunk_eq 1 62 0).symm.trans (by decide +kernel)
private theorem w106At062Chunk01 : wChunk 1 62 1 = true := (Fast.chunk_eq 1 62 1).symm.trans (by decide +kernel)
private theorem w106At062Chunk02 : wChunk 1 62 2 = true := (Fast.chunk_eq 1 62 2).symm.trans (by decide +kernel)
private theorem w106At062Chunk03 : wChunk 1 62 3 = true := (Fast.chunk_eq 1 62 3).symm.trans (by decide +kernel)
private theorem w106At062Chunk04 : wChunk 1 62 4 = true := (Fast.chunk_eq 1 62 4).symm.trans (by decide +kernel)
private theorem w106At062Chunk05 : wChunk 1 62 5 = true := (Fast.chunk_eq 1 62 5).symm.trans (by decide +kernel)
private theorem w106At062Chunk06 : wChunk 1 62 6 = true := (Fast.chunk_eq 1 62 6).symm.trans (by decide +kernel)
private theorem w106At062Chunk07 : wChunk 1 62 7 = true := (Fast.chunk_eq 1 62 7).symm.trans (by decide +kernel)
private theorem w106At062Chunk08 : wChunk 1 62 8 = true := (Fast.chunk_eq 1 62 8).symm.trans (by decide +kernel)
private theorem w106At062Chunk09 : wChunk 1 62 9 = true := (Fast.chunk_eq 1 62 9).symm.trans (by decide +kernel)
private theorem w106At062 : (wTest 1) 62 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 1 62) = true
  simp only [List.all_cons,List.all_nil,w106At062Chunk00,w106At062Chunk01,w106At062Chunk02,w106At062Chunk03,w106At062Chunk04,w106At062Chunk05,w106At062Chunk06,w106At062Chunk07,w106At062Chunk08,w106At062Chunk09,Bool.and_self]
theorem w106Pass : w106Ids.all (wTest 1) = true := by
  simp only [w106Ids,List.all_cons,List.all_nil,w106At054,w106At055,w106At056,w106At057,w106At058,w106At059,w106At060,w106At061,w106At062,Bool.and_self]

end Frankl.Certificate.Data
