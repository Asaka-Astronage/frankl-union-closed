module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w306Ids : List ℕ := [54,55,56,57,58,59,60,61,62]
private theorem w306At054Chunk00 : wChunk 3 54 0 = true := (Fast.chunk_eq 3 54 0).symm.trans (by decide +kernel)
private theorem w306At054Chunk01 : wChunk 3 54 1 = true := (Fast.chunk_eq 3 54 1).symm.trans (by decide +kernel)
private theorem w306At054Chunk02 : wChunk 3 54 2 = true := (Fast.chunk_eq 3 54 2).symm.trans (by decide +kernel)
private theorem w306At054Chunk03 : wChunk 3 54 3 = true := (Fast.chunk_eq 3 54 3).symm.trans (by decide +kernel)
private theorem w306At054Chunk04 : wChunk 3 54 4 = true := (Fast.chunk_eq 3 54 4).symm.trans (by decide +kernel)
private theorem w306At054Chunk05 : wChunk 3 54 5 = true := (Fast.chunk_eq 3 54 5).symm.trans (by decide +kernel)
private theorem w306At054Chunk06 : wChunk 3 54 6 = true := (Fast.chunk_eq 3 54 6).symm.trans (by decide +kernel)
private theorem w306At054Chunk07 : wChunk 3 54 7 = true := (Fast.chunk_eq 3 54 7).symm.trans (by decide +kernel)
private theorem w306At054Chunk08 : wChunk 3 54 8 = true := (Fast.chunk_eq 3 54 8).symm.trans (by decide +kernel)
private theorem w306At054Chunk09 : wChunk 3 54 9 = true := (Fast.chunk_eq 3 54 9).symm.trans (by decide +kernel)
private theorem w306At054Chunk10 : wChunk 3 54 10 = true := (Fast.chunk_eq 3 54 10).symm.trans (by decide +kernel)
private theorem w306At054 : (wTest 3) 54 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 3 54) = true
  simp only [List.all_cons,List.all_nil,w306At054Chunk00,w306At054Chunk01,w306At054Chunk02,w306At054Chunk03,w306At054Chunk04,w306At054Chunk05,w306At054Chunk06,w306At054Chunk07,w306At054Chunk08,w306At054Chunk09,w306At054Chunk10,Bool.and_self]
private theorem w306At055Chunk00 : wChunk 3 55 0 = true := (Fast.chunk_eq 3 55 0).symm.trans (by decide +kernel)
private theorem w306At055Chunk01 : wChunk 3 55 1 = true := (Fast.chunk_eq 3 55 1).symm.trans (by decide +kernel)
private theorem w306At055Chunk02 : wChunk 3 55 2 = true := (Fast.chunk_eq 3 55 2).symm.trans (by decide +kernel)
private theorem w306At055Chunk03 : wChunk 3 55 3 = true := (Fast.chunk_eq 3 55 3).symm.trans (by decide +kernel)
private theorem w306At055Chunk04 : wChunk 3 55 4 = true := (Fast.chunk_eq 3 55 4).symm.trans (by decide +kernel)
private theorem w306At055Chunk05 : wChunk 3 55 5 = true := (Fast.chunk_eq 3 55 5).symm.trans (by decide +kernel)
private theorem w306At055Chunk06 : wChunk 3 55 6 = true := (Fast.chunk_eq 3 55 6).symm.trans (by decide +kernel)
private theorem w306At055Chunk07 : wChunk 3 55 7 = true := (Fast.chunk_eq 3 55 7).symm.trans (by decide +kernel)
private theorem w306At055Chunk08 : wChunk 3 55 8 = true := (Fast.chunk_eq 3 55 8).symm.trans (by decide +kernel)
private theorem w306At055Chunk09 : wChunk 3 55 9 = true := (Fast.chunk_eq 3 55 9).symm.trans (by decide +kernel)
private theorem w306At055Chunk10 : wChunk 3 55 10 = true := (Fast.chunk_eq 3 55 10).symm.trans (by decide +kernel)
private theorem w306At055 : (wTest 3) 55 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 3 55) = true
  simp only [List.all_cons,List.all_nil,w306At055Chunk00,w306At055Chunk01,w306At055Chunk02,w306At055Chunk03,w306At055Chunk04,w306At055Chunk05,w306At055Chunk06,w306At055Chunk07,w306At055Chunk08,w306At055Chunk09,w306At055Chunk10,Bool.and_self]
private theorem w306At056Chunk00 : wChunk 3 56 0 = true := (Fast.chunk_eq 3 56 0).symm.trans (by decide +kernel)
private theorem w306At056Chunk01 : wChunk 3 56 1 = true := (Fast.chunk_eq 3 56 1).symm.trans (by decide +kernel)
private theorem w306At056Chunk02 : wChunk 3 56 2 = true := (Fast.chunk_eq 3 56 2).symm.trans (by decide +kernel)
private theorem w306At056Chunk03 : wChunk 3 56 3 = true := (Fast.chunk_eq 3 56 3).symm.trans (by decide +kernel)
private theorem w306At056Chunk04 : wChunk 3 56 4 = true := (Fast.chunk_eq 3 56 4).symm.trans (by decide +kernel)
private theorem w306At056Chunk05 : wChunk 3 56 5 = true := (Fast.chunk_eq 3 56 5).symm.trans (by decide +kernel)
private theorem w306At056Chunk06 : wChunk 3 56 6 = true := (Fast.chunk_eq 3 56 6).symm.trans (by decide +kernel)
private theorem w306At056Chunk07 : wChunk 3 56 7 = true := (Fast.chunk_eq 3 56 7).symm.trans (by decide +kernel)
private theorem w306At056Chunk08 : wChunk 3 56 8 = true := (Fast.chunk_eq 3 56 8).symm.trans (by decide +kernel)
private theorem w306At056Chunk09 : wChunk 3 56 9 = true := (Fast.chunk_eq 3 56 9).symm.trans (by decide +kernel)
private theorem w306At056Chunk10 : wChunk 3 56 10 = true := (Fast.chunk_eq 3 56 10).symm.trans (by decide +kernel)
private theorem w306At056 : (wTest 3) 56 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 3 56) = true
  simp only [List.all_cons,List.all_nil,w306At056Chunk00,w306At056Chunk01,w306At056Chunk02,w306At056Chunk03,w306At056Chunk04,w306At056Chunk05,w306At056Chunk06,w306At056Chunk07,w306At056Chunk08,w306At056Chunk09,w306At056Chunk10,Bool.and_self]
private theorem w306At057Chunk00 : wChunk 3 57 0 = true := (Fast.chunk_eq 3 57 0).symm.trans (by decide +kernel)
private theorem w306At057Chunk01 : wChunk 3 57 1 = true := (Fast.chunk_eq 3 57 1).symm.trans (by decide +kernel)
private theorem w306At057Chunk02 : wChunk 3 57 2 = true := (Fast.chunk_eq 3 57 2).symm.trans (by decide +kernel)
private theorem w306At057Chunk03 : wChunk 3 57 3 = true := (Fast.chunk_eq 3 57 3).symm.trans (by decide +kernel)
private theorem w306At057Chunk04 : wChunk 3 57 4 = true := (Fast.chunk_eq 3 57 4).symm.trans (by decide +kernel)
private theorem w306At057Chunk05 : wChunk 3 57 5 = true := (Fast.chunk_eq 3 57 5).symm.trans (by decide +kernel)
private theorem w306At057Chunk06 : wChunk 3 57 6 = true := (Fast.chunk_eq 3 57 6).symm.trans (by decide +kernel)
private theorem w306At057Chunk07 : wChunk 3 57 7 = true := (Fast.chunk_eq 3 57 7).symm.trans (by decide +kernel)
private theorem w306At057Chunk08 : wChunk 3 57 8 = true := (Fast.chunk_eq 3 57 8).symm.trans (by decide +kernel)
private theorem w306At057Chunk09 : wChunk 3 57 9 = true := (Fast.chunk_eq 3 57 9).symm.trans (by decide +kernel)
private theorem w306At057Chunk10 : wChunk 3 57 10 = true := (Fast.chunk_eq 3 57 10).symm.trans (by decide +kernel)
private theorem w306At057 : (wTest 3) 57 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 3 57) = true
  simp only [List.all_cons,List.all_nil,w306At057Chunk00,w306At057Chunk01,w306At057Chunk02,w306At057Chunk03,w306At057Chunk04,w306At057Chunk05,w306At057Chunk06,w306At057Chunk07,w306At057Chunk08,w306At057Chunk09,w306At057Chunk10,Bool.and_self]
private theorem w306At058Chunk00 : wChunk 3 58 0 = true := (Fast.chunk_eq 3 58 0).symm.trans (by decide +kernel)
private theorem w306At058Chunk01 : wChunk 3 58 1 = true := (Fast.chunk_eq 3 58 1).symm.trans (by decide +kernel)
private theorem w306At058Chunk02 : wChunk 3 58 2 = true := (Fast.chunk_eq 3 58 2).symm.trans (by decide +kernel)
private theorem w306At058Chunk03 : wChunk 3 58 3 = true := (Fast.chunk_eq 3 58 3).symm.trans (by decide +kernel)
private theorem w306At058Chunk04 : wChunk 3 58 4 = true := (Fast.chunk_eq 3 58 4).symm.trans (by decide +kernel)
private theorem w306At058Chunk05 : wChunk 3 58 5 = true := (Fast.chunk_eq 3 58 5).symm.trans (by decide +kernel)
private theorem w306At058Chunk06 : wChunk 3 58 6 = true := (Fast.chunk_eq 3 58 6).symm.trans (by decide +kernel)
private theorem w306At058Chunk07 : wChunk 3 58 7 = true := (Fast.chunk_eq 3 58 7).symm.trans (by decide +kernel)
private theorem w306At058Chunk08 : wChunk 3 58 8 = true := (Fast.chunk_eq 3 58 8).symm.trans (by decide +kernel)
private theorem w306At058Chunk09 : wChunk 3 58 9 = true := (Fast.chunk_eq 3 58 9).symm.trans (by decide +kernel)
private theorem w306At058Chunk10 : wChunk 3 58 10 = true := (Fast.chunk_eq 3 58 10).symm.trans (by decide +kernel)
private theorem w306At058 : (wTest 3) 58 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 3 58) = true
  simp only [List.all_cons,List.all_nil,w306At058Chunk00,w306At058Chunk01,w306At058Chunk02,w306At058Chunk03,w306At058Chunk04,w306At058Chunk05,w306At058Chunk06,w306At058Chunk07,w306At058Chunk08,w306At058Chunk09,w306At058Chunk10,Bool.and_self]
private theorem w306At059Chunk00 : wChunk 3 59 0 = true := (Fast.chunk_eq 3 59 0).symm.trans (by decide +kernel)
private theorem w306At059Chunk01 : wChunk 3 59 1 = true := (Fast.chunk_eq 3 59 1).symm.trans (by decide +kernel)
private theorem w306At059Chunk02 : wChunk 3 59 2 = true := (Fast.chunk_eq 3 59 2).symm.trans (by decide +kernel)
private theorem w306At059Chunk03 : wChunk 3 59 3 = true := (Fast.chunk_eq 3 59 3).symm.trans (by decide +kernel)
private theorem w306At059Chunk04 : wChunk 3 59 4 = true := (Fast.chunk_eq 3 59 4).symm.trans (by decide +kernel)
private theorem w306At059Chunk05 : wChunk 3 59 5 = true := (Fast.chunk_eq 3 59 5).symm.trans (by decide +kernel)
private theorem w306At059Chunk06 : wChunk 3 59 6 = true := (Fast.chunk_eq 3 59 6).symm.trans (by decide +kernel)
private theorem w306At059Chunk07 : wChunk 3 59 7 = true := (Fast.chunk_eq 3 59 7).symm.trans (by decide +kernel)
private theorem w306At059Chunk08 : wChunk 3 59 8 = true := (Fast.chunk_eq 3 59 8).symm.trans (by decide +kernel)
private theorem w306At059Chunk09 : wChunk 3 59 9 = true := (Fast.chunk_eq 3 59 9).symm.trans (by decide +kernel)
private theorem w306At059Chunk10 : wChunk 3 59 10 = true := (Fast.chunk_eq 3 59 10).symm.trans (by decide +kernel)
private theorem w306At059 : (wTest 3) 59 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 3 59) = true
  simp only [List.all_cons,List.all_nil,w306At059Chunk00,w306At059Chunk01,w306At059Chunk02,w306At059Chunk03,w306At059Chunk04,w306At059Chunk05,w306At059Chunk06,w306At059Chunk07,w306At059Chunk08,w306At059Chunk09,w306At059Chunk10,Bool.and_self]
private theorem w306At060Chunk00 : wChunk 3 60 0 = true := (Fast.chunk_eq 3 60 0).symm.trans (by decide +kernel)
private theorem w306At060Chunk01 : wChunk 3 60 1 = true := (Fast.chunk_eq 3 60 1).symm.trans (by decide +kernel)
private theorem w306At060Chunk02 : wChunk 3 60 2 = true := (Fast.chunk_eq 3 60 2).symm.trans (by decide +kernel)
private theorem w306At060Chunk03 : wChunk 3 60 3 = true := (Fast.chunk_eq 3 60 3).symm.trans (by decide +kernel)
private theorem w306At060Chunk04 : wChunk 3 60 4 = true := (Fast.chunk_eq 3 60 4).symm.trans (by decide +kernel)
private theorem w306At060Chunk05 : wChunk 3 60 5 = true := (Fast.chunk_eq 3 60 5).symm.trans (by decide +kernel)
private theorem w306At060Chunk06 : wChunk 3 60 6 = true := (Fast.chunk_eq 3 60 6).symm.trans (by decide +kernel)
private theorem w306At060Chunk07 : wChunk 3 60 7 = true := (Fast.chunk_eq 3 60 7).symm.trans (by decide +kernel)
private theorem w306At060Chunk08 : wChunk 3 60 8 = true := (Fast.chunk_eq 3 60 8).symm.trans (by decide +kernel)
private theorem w306At060Chunk09 : wChunk 3 60 9 = true := (Fast.chunk_eq 3 60 9).symm.trans (by decide +kernel)
private theorem w306At060Chunk10 : wChunk 3 60 10 = true := (Fast.chunk_eq 3 60 10).symm.trans (by decide +kernel)
private theorem w306At060 : (wTest 3) 60 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10].all (wChunk 3 60) = true
  simp only [List.all_cons,List.all_nil,w306At060Chunk00,w306At060Chunk01,w306At060Chunk02,w306At060Chunk03,w306At060Chunk04,w306At060Chunk05,w306At060Chunk06,w306At060Chunk07,w306At060Chunk08,w306At060Chunk09,w306At060Chunk10,Bool.and_self]
private theorem w306At061Chunk00 : wChunk 3 61 0 = true := (Fast.chunk_eq 3 61 0).symm.trans (by decide +kernel)
private theorem w306At061Chunk01 : wChunk 3 61 1 = true := (Fast.chunk_eq 3 61 1).symm.trans (by decide +kernel)
private theorem w306At061Chunk02 : wChunk 3 61 2 = true := (Fast.chunk_eq 3 61 2).symm.trans (by decide +kernel)
private theorem w306At061Chunk03 : wChunk 3 61 3 = true := (Fast.chunk_eq 3 61 3).symm.trans (by decide +kernel)
private theorem w306At061Chunk04 : wChunk 3 61 4 = true := (Fast.chunk_eq 3 61 4).symm.trans (by decide +kernel)
private theorem w306At061Chunk05 : wChunk 3 61 5 = true := (Fast.chunk_eq 3 61 5).symm.trans (by decide +kernel)
private theorem w306At061Chunk06 : wChunk 3 61 6 = true := (Fast.chunk_eq 3 61 6).symm.trans (by decide +kernel)
private theorem w306At061Chunk07 : wChunk 3 61 7 = true := (Fast.chunk_eq 3 61 7).symm.trans (by decide +kernel)
private theorem w306At061Chunk08 : wChunk 3 61 8 = true := (Fast.chunk_eq 3 61 8).symm.trans (by decide +kernel)
private theorem w306At061Chunk09 : wChunk 3 61 9 = true := (Fast.chunk_eq 3 61 9).symm.trans (by decide +kernel)
private theorem w306At061 : (wTest 3) 61 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 61) = true
  simp only [List.all_cons,List.all_nil,w306At061Chunk00,w306At061Chunk01,w306At061Chunk02,w306At061Chunk03,w306At061Chunk04,w306At061Chunk05,w306At061Chunk06,w306At061Chunk07,w306At061Chunk08,w306At061Chunk09,Bool.and_self]
private theorem w306At062Chunk00 : wChunk 3 62 0 = true := (Fast.chunk_eq 3 62 0).symm.trans (by decide +kernel)
private theorem w306At062Chunk01 : wChunk 3 62 1 = true := (Fast.chunk_eq 3 62 1).symm.trans (by decide +kernel)
private theorem w306At062Chunk02 : wChunk 3 62 2 = true := (Fast.chunk_eq 3 62 2).symm.trans (by decide +kernel)
private theorem w306At062Chunk03 : wChunk 3 62 3 = true := (Fast.chunk_eq 3 62 3).symm.trans (by decide +kernel)
private theorem w306At062Chunk04 : wChunk 3 62 4 = true := (Fast.chunk_eq 3 62 4).symm.trans (by decide +kernel)
private theorem w306At062Chunk05 : wChunk 3 62 5 = true := (Fast.chunk_eq 3 62 5).symm.trans (by decide +kernel)
private theorem w306At062Chunk06 : wChunk 3 62 6 = true := (Fast.chunk_eq 3 62 6).symm.trans (by decide +kernel)
private theorem w306At062Chunk07 : wChunk 3 62 7 = true := (Fast.chunk_eq 3 62 7).symm.trans (by decide +kernel)
private theorem w306At062Chunk08 : wChunk 3 62 8 = true := (Fast.chunk_eq 3 62 8).symm.trans (by decide +kernel)
private theorem w306At062Chunk09 : wChunk 3 62 9 = true := (Fast.chunk_eq 3 62 9).symm.trans (by decide +kernel)
private theorem w306At062 : (wTest 3) 62 = true := by
  change [0,1,2,3,4,5,6,7,8,9].all (wChunk 3 62) = true
  simp only [List.all_cons,List.all_nil,w306At062Chunk00,w306At062Chunk01,w306At062Chunk02,w306At062Chunk03,w306At062Chunk04,w306At062Chunk05,w306At062Chunk06,w306At062Chunk07,w306At062Chunk08,w306At062Chunk09,Bool.and_self]
theorem w306Pass : w306Ids.all (wTest 3) = true := by
  simp only [w306Ids,List.all_cons,List.all_nil,w306At054,w306At055,w306At056,w306At057,w306At058,w306At059,w306At060,w306At061,w306At062,Bool.and_self]

end Frankl.Certificate.Data
