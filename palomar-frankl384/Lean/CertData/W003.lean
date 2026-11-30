module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w003Ids : List ℕ := [27,28,29,30,31,32,33,34,35]
private theorem w003At027Chunk00 : wChunk 0 27 0 = true := (Fast.chunk_eq 0 27 0).symm.trans (by decide +kernel)
private theorem w003At027Chunk01 : wChunk 0 27 1 = true := (Fast.chunk_eq 0 27 1).symm.trans (by decide +kernel)
private theorem w003At027Chunk02 : wChunk 0 27 2 = true := (Fast.chunk_eq 0 27 2).symm.trans (by decide +kernel)
private theorem w003At027Chunk03 : wChunk 0 27 3 = true := (Fast.chunk_eq 0 27 3).symm.trans (by decide +kernel)
private theorem w003At027Chunk04 : wChunk 0 27 4 = true := (Fast.chunk_eq 0 27 4).symm.trans (by decide +kernel)
private theorem w003At027Chunk05 : wChunk 0 27 5 = true := (Fast.chunk_eq 0 27 5).symm.trans (by decide +kernel)
private theorem w003At027Chunk06 : wChunk 0 27 6 = true := (Fast.chunk_eq 0 27 6).symm.trans (by decide +kernel)
private theorem w003At027Chunk07 : wChunk 0 27 7 = true := (Fast.chunk_eq 0 27 7).symm.trans (by decide +kernel)
private theorem w003At027Chunk08 : wChunk 0 27 8 = true := (Fast.chunk_eq 0 27 8).symm.trans (by decide +kernel)
private theorem w003At027Chunk09 : wChunk 0 27 9 = true := (Fast.chunk_eq 0 27 9).symm.trans (by decide +kernel)
private theorem w003At027Chunk10 : wChunk 0 27 10 = true := (Fast.chunk_eq 0 27 10).symm.trans (by decide +kernel)
private theorem w003At027Chunk11 : wChunk 0 27 11 = true := (Fast.chunk_eq 0 27 11).symm.trans (by decide +kernel)
private theorem w003At027Chunk12 : wChunk 0 27 12 = true := (Fast.chunk_eq 0 27 12).symm.trans (by decide +kernel)
private theorem w003At027Chunk13 : wChunk 0 27 13 = true := (Fast.chunk_eq 0 27 13).symm.trans (by decide +kernel)
private theorem w003At027Chunk14 : wChunk 0 27 14 = true := (Fast.chunk_eq 0 27 14).symm.trans (by decide +kernel)
private theorem w003At027 : (wTest 0) 27 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 27) = true
  simp only [List.all_cons,List.all_nil,w003At027Chunk00,w003At027Chunk01,w003At027Chunk02,w003At027Chunk03,w003At027Chunk04,w003At027Chunk05,w003At027Chunk06,w003At027Chunk07,w003At027Chunk08,w003At027Chunk09,w003At027Chunk10,w003At027Chunk11,w003At027Chunk12,w003At027Chunk13,w003At027Chunk14,Bool.and_self]
private theorem w003At028Chunk00 : wChunk 0 28 0 = true := (Fast.chunk_eq 0 28 0).symm.trans (by decide +kernel)
private theorem w003At028Chunk01 : wChunk 0 28 1 = true := (Fast.chunk_eq 0 28 1).symm.trans (by decide +kernel)
private theorem w003At028Chunk02 : wChunk 0 28 2 = true := (Fast.chunk_eq 0 28 2).symm.trans (by decide +kernel)
private theorem w003At028Chunk03 : wChunk 0 28 3 = true := (Fast.chunk_eq 0 28 3).symm.trans (by decide +kernel)
private theorem w003At028Chunk04 : wChunk 0 28 4 = true := (Fast.chunk_eq 0 28 4).symm.trans (by decide +kernel)
private theorem w003At028Chunk05 : wChunk 0 28 5 = true := (Fast.chunk_eq 0 28 5).symm.trans (by decide +kernel)
private theorem w003At028Chunk06 : wChunk 0 28 6 = true := (Fast.chunk_eq 0 28 6).symm.trans (by decide +kernel)
private theorem w003At028Chunk07 : wChunk 0 28 7 = true := (Fast.chunk_eq 0 28 7).symm.trans (by decide +kernel)
private theorem w003At028Chunk08 : wChunk 0 28 8 = true := (Fast.chunk_eq 0 28 8).symm.trans (by decide +kernel)
private theorem w003At028Chunk09 : wChunk 0 28 9 = true := (Fast.chunk_eq 0 28 9).symm.trans (by decide +kernel)
private theorem w003At028Chunk10 : wChunk 0 28 10 = true := (Fast.chunk_eq 0 28 10).symm.trans (by decide +kernel)
private theorem w003At028Chunk11 : wChunk 0 28 11 = true := (Fast.chunk_eq 0 28 11).symm.trans (by decide +kernel)
private theorem w003At028Chunk12 : wChunk 0 28 12 = true := (Fast.chunk_eq 0 28 12).symm.trans (by decide +kernel)
private theorem w003At028Chunk13 : wChunk 0 28 13 = true := (Fast.chunk_eq 0 28 13).symm.trans (by decide +kernel)
private theorem w003At028Chunk14 : wChunk 0 28 14 = true := (Fast.chunk_eq 0 28 14).symm.trans (by decide +kernel)
private theorem w003At028 : (wTest 0) 28 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 28) = true
  simp only [List.all_cons,List.all_nil,w003At028Chunk00,w003At028Chunk01,w003At028Chunk02,w003At028Chunk03,w003At028Chunk04,w003At028Chunk05,w003At028Chunk06,w003At028Chunk07,w003At028Chunk08,w003At028Chunk09,w003At028Chunk10,w003At028Chunk11,w003At028Chunk12,w003At028Chunk13,w003At028Chunk14,Bool.and_self]
private theorem w003At029Chunk00 : wChunk 0 29 0 = true := (Fast.chunk_eq 0 29 0).symm.trans (by decide +kernel)
private theorem w003At029Chunk01 : wChunk 0 29 1 = true := (Fast.chunk_eq 0 29 1).symm.trans (by decide +kernel)
private theorem w003At029Chunk02 : wChunk 0 29 2 = true := (Fast.chunk_eq 0 29 2).symm.trans (by decide +kernel)
private theorem w003At029Chunk03 : wChunk 0 29 3 = true := (Fast.chunk_eq 0 29 3).symm.trans (by decide +kernel)
private theorem w003At029Chunk04 : wChunk 0 29 4 = true := (Fast.chunk_eq 0 29 4).symm.trans (by decide +kernel)
private theorem w003At029Chunk05 : wChunk 0 29 5 = true := (Fast.chunk_eq 0 29 5).symm.trans (by decide +kernel)
private theorem w003At029Chunk06 : wChunk 0 29 6 = true := (Fast.chunk_eq 0 29 6).symm.trans (by decide +kernel)
private theorem w003At029Chunk07 : wChunk 0 29 7 = true := (Fast.chunk_eq 0 29 7).symm.trans (by decide +kernel)
private theorem w003At029Chunk08 : wChunk 0 29 8 = true := (Fast.chunk_eq 0 29 8).symm.trans (by decide +kernel)
private theorem w003At029Chunk09 : wChunk 0 29 9 = true := (Fast.chunk_eq 0 29 9).symm.trans (by decide +kernel)
private theorem w003At029Chunk10 : wChunk 0 29 10 = true := (Fast.chunk_eq 0 29 10).symm.trans (by decide +kernel)
private theorem w003At029Chunk11 : wChunk 0 29 11 = true := (Fast.chunk_eq 0 29 11).symm.trans (by decide +kernel)
private theorem w003At029Chunk12 : wChunk 0 29 12 = true := (Fast.chunk_eq 0 29 12).symm.trans (by decide +kernel)
private theorem w003At029Chunk13 : wChunk 0 29 13 = true := (Fast.chunk_eq 0 29 13).symm.trans (by decide +kernel)
private theorem w003At029 : (wTest 0) 29 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 0 29) = true
  simp only [List.all_cons,List.all_nil,w003At029Chunk00,w003At029Chunk01,w003At029Chunk02,w003At029Chunk03,w003At029Chunk04,w003At029Chunk05,w003At029Chunk06,w003At029Chunk07,w003At029Chunk08,w003At029Chunk09,w003At029Chunk10,w003At029Chunk11,w003At029Chunk12,w003At029Chunk13,Bool.and_self]
private theorem w003At030Chunk00 : wChunk 0 30 0 = true := (Fast.chunk_eq 0 30 0).symm.trans (by decide +kernel)
private theorem w003At030Chunk01 : wChunk 0 30 1 = true := (Fast.chunk_eq 0 30 1).symm.trans (by decide +kernel)
private theorem w003At030Chunk02 : wChunk 0 30 2 = true := (Fast.chunk_eq 0 30 2).symm.trans (by decide +kernel)
private theorem w003At030Chunk03 : wChunk 0 30 3 = true := (Fast.chunk_eq 0 30 3).symm.trans (by decide +kernel)
private theorem w003At030Chunk04 : wChunk 0 30 4 = true := (Fast.chunk_eq 0 30 4).symm.trans (by decide +kernel)
private theorem w003At030Chunk05 : wChunk 0 30 5 = true := (Fast.chunk_eq 0 30 5).symm.trans (by decide +kernel)
private theorem w003At030Chunk06 : wChunk 0 30 6 = true := (Fast.chunk_eq 0 30 6).symm.trans (by decide +kernel)
private theorem w003At030Chunk07 : wChunk 0 30 7 = true := (Fast.chunk_eq 0 30 7).symm.trans (by decide +kernel)
private theorem w003At030Chunk08 : wChunk 0 30 8 = true := (Fast.chunk_eq 0 30 8).symm.trans (by decide +kernel)
private theorem w003At030Chunk09 : wChunk 0 30 9 = true := (Fast.chunk_eq 0 30 9).symm.trans (by decide +kernel)
private theorem w003At030Chunk10 : wChunk 0 30 10 = true := (Fast.chunk_eq 0 30 10).symm.trans (by decide +kernel)
private theorem w003At030Chunk11 : wChunk 0 30 11 = true := (Fast.chunk_eq 0 30 11).symm.trans (by decide +kernel)
private theorem w003At030Chunk12 : wChunk 0 30 12 = true := (Fast.chunk_eq 0 30 12).symm.trans (by decide +kernel)
private theorem w003At030Chunk13 : wChunk 0 30 13 = true := (Fast.chunk_eq 0 30 13).symm.trans (by decide +kernel)
private theorem w003At030 : (wTest 0) 30 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 0 30) = true
  simp only [List.all_cons,List.all_nil,w003At030Chunk00,w003At030Chunk01,w003At030Chunk02,w003At030Chunk03,w003At030Chunk04,w003At030Chunk05,w003At030Chunk06,w003At030Chunk07,w003At030Chunk08,w003At030Chunk09,w003At030Chunk10,w003At030Chunk11,w003At030Chunk12,w003At030Chunk13,Bool.and_self]
private theorem w003At031Chunk00 : wChunk 0 31 0 = true := (Fast.chunk_eq 0 31 0).symm.trans (by decide +kernel)
private theorem w003At031Chunk01 : wChunk 0 31 1 = true := (Fast.chunk_eq 0 31 1).symm.trans (by decide +kernel)
private theorem w003At031Chunk02 : wChunk 0 31 2 = true := (Fast.chunk_eq 0 31 2).symm.trans (by decide +kernel)
private theorem w003At031Chunk03 : wChunk 0 31 3 = true := (Fast.chunk_eq 0 31 3).symm.trans (by decide +kernel)
private theorem w003At031Chunk04 : wChunk 0 31 4 = true := (Fast.chunk_eq 0 31 4).symm.trans (by decide +kernel)
private theorem w003At031Chunk05 : wChunk 0 31 5 = true := (Fast.chunk_eq 0 31 5).symm.trans (by decide +kernel)
private theorem w003At031Chunk06 : wChunk 0 31 6 = true := (Fast.chunk_eq 0 31 6).symm.trans (by decide +kernel)
private theorem w003At031Chunk07 : wChunk 0 31 7 = true := (Fast.chunk_eq 0 31 7).symm.trans (by decide +kernel)
private theorem w003At031Chunk08 : wChunk 0 31 8 = true := (Fast.chunk_eq 0 31 8).symm.trans (by decide +kernel)
private theorem w003At031Chunk09 : wChunk 0 31 9 = true := (Fast.chunk_eq 0 31 9).symm.trans (by decide +kernel)
private theorem w003At031Chunk10 : wChunk 0 31 10 = true := (Fast.chunk_eq 0 31 10).symm.trans (by decide +kernel)
private theorem w003At031Chunk11 : wChunk 0 31 11 = true := (Fast.chunk_eq 0 31 11).symm.trans (by decide +kernel)
private theorem w003At031Chunk12 : wChunk 0 31 12 = true := (Fast.chunk_eq 0 31 12).symm.trans (by decide +kernel)
private theorem w003At031Chunk13 : wChunk 0 31 13 = true := (Fast.chunk_eq 0 31 13).symm.trans (by decide +kernel)
private theorem w003At031 : (wTest 0) 31 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 0 31) = true
  simp only [List.all_cons,List.all_nil,w003At031Chunk00,w003At031Chunk01,w003At031Chunk02,w003At031Chunk03,w003At031Chunk04,w003At031Chunk05,w003At031Chunk06,w003At031Chunk07,w003At031Chunk08,w003At031Chunk09,w003At031Chunk10,w003At031Chunk11,w003At031Chunk12,w003At031Chunk13,Bool.and_self]
private theorem w003At032Chunk00 : wChunk 0 32 0 = true := (Fast.chunk_eq 0 32 0).symm.trans (by decide +kernel)
private theorem w003At032Chunk01 : wChunk 0 32 1 = true := (Fast.chunk_eq 0 32 1).symm.trans (by decide +kernel)
private theorem w003At032Chunk02 : wChunk 0 32 2 = true := (Fast.chunk_eq 0 32 2).symm.trans (by decide +kernel)
private theorem w003At032Chunk03 : wChunk 0 32 3 = true := (Fast.chunk_eq 0 32 3).symm.trans (by decide +kernel)
private theorem w003At032Chunk04 : wChunk 0 32 4 = true := (Fast.chunk_eq 0 32 4).symm.trans (by decide +kernel)
private theorem w003At032Chunk05 : wChunk 0 32 5 = true := (Fast.chunk_eq 0 32 5).symm.trans (by decide +kernel)
private theorem w003At032Chunk06 : wChunk 0 32 6 = true := (Fast.chunk_eq 0 32 6).symm.trans (by decide +kernel)
private theorem w003At032Chunk07 : wChunk 0 32 7 = true := (Fast.chunk_eq 0 32 7).symm.trans (by decide +kernel)
private theorem w003At032Chunk08 : wChunk 0 32 8 = true := (Fast.chunk_eq 0 32 8).symm.trans (by decide +kernel)
private theorem w003At032Chunk09 : wChunk 0 32 9 = true := (Fast.chunk_eq 0 32 9).symm.trans (by decide +kernel)
private theorem w003At032Chunk10 : wChunk 0 32 10 = true := (Fast.chunk_eq 0 32 10).symm.trans (by decide +kernel)
private theorem w003At032Chunk11 : wChunk 0 32 11 = true := (Fast.chunk_eq 0 32 11).symm.trans (by decide +kernel)
private theorem w003At032Chunk12 : wChunk 0 32 12 = true := (Fast.chunk_eq 0 32 12).symm.trans (by decide +kernel)
private theorem w003At032Chunk13 : wChunk 0 32 13 = true := (Fast.chunk_eq 0 32 13).symm.trans (by decide +kernel)
private theorem w003At032 : (wTest 0) 32 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 0 32) = true
  simp only [List.all_cons,List.all_nil,w003At032Chunk00,w003At032Chunk01,w003At032Chunk02,w003At032Chunk03,w003At032Chunk04,w003At032Chunk05,w003At032Chunk06,w003At032Chunk07,w003At032Chunk08,w003At032Chunk09,w003At032Chunk10,w003At032Chunk11,w003At032Chunk12,w003At032Chunk13,Bool.and_self]
private theorem w003At033Chunk00 : wChunk 0 33 0 = true := (Fast.chunk_eq 0 33 0).symm.trans (by decide +kernel)
private theorem w003At033Chunk01 : wChunk 0 33 1 = true := (Fast.chunk_eq 0 33 1).symm.trans (by decide +kernel)
private theorem w003At033Chunk02 : wChunk 0 33 2 = true := (Fast.chunk_eq 0 33 2).symm.trans (by decide +kernel)
private theorem w003At033Chunk03 : wChunk 0 33 3 = true := (Fast.chunk_eq 0 33 3).symm.trans (by decide +kernel)
private theorem w003At033Chunk04 : wChunk 0 33 4 = true := (Fast.chunk_eq 0 33 4).symm.trans (by decide +kernel)
private theorem w003At033Chunk05 : wChunk 0 33 5 = true := (Fast.chunk_eq 0 33 5).symm.trans (by decide +kernel)
private theorem w003At033Chunk06 : wChunk 0 33 6 = true := (Fast.chunk_eq 0 33 6).symm.trans (by decide +kernel)
private theorem w003At033Chunk07 : wChunk 0 33 7 = true := (Fast.chunk_eq 0 33 7).symm.trans (by decide +kernel)
private theorem w003At033Chunk08 : wChunk 0 33 8 = true := (Fast.chunk_eq 0 33 8).symm.trans (by decide +kernel)
private theorem w003At033Chunk09 : wChunk 0 33 9 = true := (Fast.chunk_eq 0 33 9).symm.trans (by decide +kernel)
private theorem w003At033Chunk10 : wChunk 0 33 10 = true := (Fast.chunk_eq 0 33 10).symm.trans (by decide +kernel)
private theorem w003At033Chunk11 : wChunk 0 33 11 = true := (Fast.chunk_eq 0 33 11).symm.trans (by decide +kernel)
private theorem w003At033Chunk12 : wChunk 0 33 12 = true := (Fast.chunk_eq 0 33 12).symm.trans (by decide +kernel)
private theorem w003At033Chunk13 : wChunk 0 33 13 = true := (Fast.chunk_eq 0 33 13).symm.trans (by decide +kernel)
private theorem w003At033 : (wTest 0) 33 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 0 33) = true
  simp only [List.all_cons,List.all_nil,w003At033Chunk00,w003At033Chunk01,w003At033Chunk02,w003At033Chunk03,w003At033Chunk04,w003At033Chunk05,w003At033Chunk06,w003At033Chunk07,w003At033Chunk08,w003At033Chunk09,w003At033Chunk10,w003At033Chunk11,w003At033Chunk12,w003At033Chunk13,Bool.and_self]
private theorem w003At034Chunk00 : wChunk 0 34 0 = true := (Fast.chunk_eq 0 34 0).symm.trans (by decide +kernel)
private theorem w003At034Chunk01 : wChunk 0 34 1 = true := (Fast.chunk_eq 0 34 1).symm.trans (by decide +kernel)
private theorem w003At034Chunk02 : wChunk 0 34 2 = true := (Fast.chunk_eq 0 34 2).symm.trans (by decide +kernel)
private theorem w003At034Chunk03 : wChunk 0 34 3 = true := (Fast.chunk_eq 0 34 3).symm.trans (by decide +kernel)
private theorem w003At034Chunk04 : wChunk 0 34 4 = true := (Fast.chunk_eq 0 34 4).symm.trans (by decide +kernel)
private theorem w003At034Chunk05 : wChunk 0 34 5 = true := (Fast.chunk_eq 0 34 5).symm.trans (by decide +kernel)
private theorem w003At034Chunk06 : wChunk 0 34 6 = true := (Fast.chunk_eq 0 34 6).symm.trans (by decide +kernel)
private theorem w003At034Chunk07 : wChunk 0 34 7 = true := (Fast.chunk_eq 0 34 7).symm.trans (by decide +kernel)
private theorem w003At034Chunk08 : wChunk 0 34 8 = true := (Fast.chunk_eq 0 34 8).symm.trans (by decide +kernel)
private theorem w003At034Chunk09 : wChunk 0 34 9 = true := (Fast.chunk_eq 0 34 9).symm.trans (by decide +kernel)
private theorem w003At034Chunk10 : wChunk 0 34 10 = true := (Fast.chunk_eq 0 34 10).symm.trans (by decide +kernel)
private theorem w003At034Chunk11 : wChunk 0 34 11 = true := (Fast.chunk_eq 0 34 11).symm.trans (by decide +kernel)
private theorem w003At034Chunk12 : wChunk 0 34 12 = true := (Fast.chunk_eq 0 34 12).symm.trans (by decide +kernel)
private theorem w003At034Chunk13 : wChunk 0 34 13 = true := (Fast.chunk_eq 0 34 13).symm.trans (by decide +kernel)
private theorem w003At034 : (wTest 0) 34 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 0 34) = true
  simp only [List.all_cons,List.all_nil,w003At034Chunk00,w003At034Chunk01,w003At034Chunk02,w003At034Chunk03,w003At034Chunk04,w003At034Chunk05,w003At034Chunk06,w003At034Chunk07,w003At034Chunk08,w003At034Chunk09,w003At034Chunk10,w003At034Chunk11,w003At034Chunk12,w003At034Chunk13,Bool.and_self]
private theorem w003At035Chunk00 : wChunk 0 35 0 = true := (Fast.chunk_eq 0 35 0).symm.trans (by decide +kernel)
private theorem w003At035Chunk01 : wChunk 0 35 1 = true := (Fast.chunk_eq 0 35 1).symm.trans (by decide +kernel)
private theorem w003At035Chunk02 : wChunk 0 35 2 = true := (Fast.chunk_eq 0 35 2).symm.trans (by decide +kernel)
private theorem w003At035Chunk03 : wChunk 0 35 3 = true := (Fast.chunk_eq 0 35 3).symm.trans (by decide +kernel)
private theorem w003At035Chunk04 : wChunk 0 35 4 = true := (Fast.chunk_eq 0 35 4).symm.trans (by decide +kernel)
private theorem w003At035Chunk05 : wChunk 0 35 5 = true := (Fast.chunk_eq 0 35 5).symm.trans (by decide +kernel)
private theorem w003At035Chunk06 : wChunk 0 35 6 = true := (Fast.chunk_eq 0 35 6).symm.trans (by decide +kernel)
private theorem w003At035Chunk07 : wChunk 0 35 7 = true := (Fast.chunk_eq 0 35 7).symm.trans (by decide +kernel)
private theorem w003At035Chunk08 : wChunk 0 35 8 = true := (Fast.chunk_eq 0 35 8).symm.trans (by decide +kernel)
private theorem w003At035Chunk09 : wChunk 0 35 9 = true := (Fast.chunk_eq 0 35 9).symm.trans (by decide +kernel)
private theorem w003At035Chunk10 : wChunk 0 35 10 = true := (Fast.chunk_eq 0 35 10).symm.trans (by decide +kernel)
private theorem w003At035Chunk11 : wChunk 0 35 11 = true := (Fast.chunk_eq 0 35 11).symm.trans (by decide +kernel)
private theorem w003At035Chunk12 : wChunk 0 35 12 = true := (Fast.chunk_eq 0 35 12).symm.trans (by decide +kernel)
private theorem w003At035Chunk13 : wChunk 0 35 13 = true := (Fast.chunk_eq 0 35 13).symm.trans (by decide +kernel)
private theorem w003At035 : (wTest 0) 35 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13].all (wChunk 0 35) = true
  simp only [List.all_cons,List.all_nil,w003At035Chunk00,w003At035Chunk01,w003At035Chunk02,w003At035Chunk03,w003At035Chunk04,w003At035Chunk05,w003At035Chunk06,w003At035Chunk07,w003At035Chunk08,w003At035Chunk09,w003At035Chunk10,w003At035Chunk11,w003At035Chunk12,w003At035Chunk13,Bool.and_self]
theorem w003Pass : w003Ids.all (wTest 0) = true := by
  simp only [w003Ids,List.all_cons,List.all_nil,w003At027,w003At028,w003At029,w003At030,w003At031,w003At032,w003At033,w003At034,w003At035,Bool.and_self]

end Frankl.Certificate.Data
