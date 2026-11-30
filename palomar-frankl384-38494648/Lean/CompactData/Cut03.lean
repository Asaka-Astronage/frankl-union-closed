module

public import Book
public import CompactData.Offers012
public import CompactData.Offers013
public import CompactData.Offers014
public import CompactData.Offers015
public import CompactData.Offers016
public import CompactData.Offers017
public import CompactData.Offers018

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders3 : ℕ → Bids
  | 3 => [(70211574,offer197)]
  | 4 => [(70211574,offer198)]
  | 5 => [(70211574,offer199)]
  | 6 => [(70211574,offer200)]
  | 7 => [(70211574,offer201)]
  | 8 => [(70211574,offer202)]
  | 9 => [(70211574,offer203)]
  | 10 => [(70211574,offer204)]
  | 11 => [(70211574,offer205)]
  | 12 => [(70211574,offer206)]
  | 13 => [(70211574,offer207)]
  | 14 => [(70205111,offer208),(4770,offer209),(1693,offer210)]
  | 15 => [(63077031,offer211),(20150,offer212),(7114393,offer213)]
  | 16 => [(70211574,offer214)]
  | 17 => [(70211574,offer215)]
  | 18 => [(70211574,offer216)]
  | 19 => [(70211574,offer217)]
  | 20 => [(70211574,offer218)]
  | 21 => [(70211574,offer219)]
  | 22 => [(70211574,offer220)]
  | 23 => [(70211574,offer221)]
  | 24 => [(70205923,offer222),(5651,offer223)]
  | 25 => [(70204151,offer224),(7423,offer225)]
  | 26 => [(70196376,offer226),(15199,offer227)]
  | 27 => [(63844121,offer228),(6367453,offer229)]
  | 28 => [(55882719,offer230),(14328855,offer231)]
  | 29 => [(49644969,offer232),(20566605,offer233)]
  | 30 => [(41537578,offer234),(28673996,offer235)]
  | 31 => [(57371233,offer236),(12840341,offer237)]
  | 32 => [(39797453,offer238),(30414121,offer239)]
  | 33 => [(35126723,offer240),(35084851,offer241)]
  | 34 => [(1149,offer242),(5123779,offer243),(65086646,offer244)]
  | 35 => [(11827,offer245),(70186707,offer246),(13040,offer247)]
  | 36 => [(70211574,offer248)]
  | 37 => [(70211574,offer249)]
  | 38 => [(70211574,offer250)]
  | 39 => [(70211574,offer251)]
  | 40 => [(70211574,offer252)]
  | 41 => [(70211574,offer253)]
  | 42 => [(70211574,offer254)]
  | 43 => [(70211574,offer255)]
  | 44 => [(70211574,offer256)]
  | 45 => [(70211574,offer257)]
  | 46 => [(70211574,offer258)]
  | 47 => [(70211574,offer259)]
  | 48 => [(70211574,offer260)]
  | 49 => [(70211574,offer261)]
  | 50 => [(70211574,offer262)]
  | 51 => [(70211574,offer263)]
  | 52 => [(70211574,offer264)]
  | 53 => [(70211574,offer265)]
  | 54 => [(70211574,offer266)]
  | 55 => [(70211574,offer267)]
  | 56 => [(70211574,offer268)]
  | 57 => [(70211574,offer269)]
  | 58 => [(70211574,offer270)]
  | 59 => [(70211574,offer271)]
  | 60 => [(70211574,offer272)]
  | 61 => [(70211574,offer273)]
  | 62 => [(70211574,offer274)]
  | 63 => [(70211574,offer275)]
  | 64 => [(70211574,offer276)]
  | 65 => [(70211574,offer277)]
  | 66 => [(70211574,offer278)]
  | 67 => [(70211574,offer279)]
  | 68 => [(70211574,offer280)]
  | 69 => [(70211574,offer281)]
  | 70 => [(70211574,offer282)]
  | 71 => [(70211574,offer283)]
  | 72 => [(70211574,offer284)]
  | 73 => [(70211574,offer285)]
  | 74 => [(6205,offer286),(70205369,offer287)]
  | 75 => [(13932,offer288),(70197642,offer289)]
  | 76 => [(70211574,offer290)]
  | 77 => [(70211574,offer291)]
  | 78 => [(70211574,offer292)]
  | 79 => [(70211574,offer292)]
  | 80 => [(70211574,offer292)]
  | 81 => [(70211574,offer292)]
  | 82 => [(70211574,offer292)]
  | 83 => [(70211574,offer292)]
  | 84 => [(70211574,offer292)]
  | 85 => [(70211574,offer292)]
  | 86 => [(70211574,offer292)]
  | 87 => [(70211574,offer292)]
  | 88 => [(70211574,offer292)]
  | 89 => [(70211574,offer292)]
  | 90 => [(70211574,offer292)]
  | 91 => [(70211574,offer292)]
  | 92 => [(70211574,offer292)]
  | 93 => [(70211574,offer292)]
  | 94 => [(70211574,offer292)]
  | 95 => [(70211574,offer292)]
  | _ => []
def cut3 : Cut := ⟨3,70211574,fun b => orders3 b.val⟩

end
end Frankl.Compact.Data
