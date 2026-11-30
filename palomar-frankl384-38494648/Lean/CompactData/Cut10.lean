module

public import Book
public import CompactData.Offers055
public import CompactData.Offers056
public import CompactData.Offers057
public import CompactData.Offers058
public import CompactData.Offers059
public import CompactData.Offers060
public import CompactData.Offers061

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders10 : ℕ → Bids
  | 10 => [(78926927,offer885)]
  | 11 => [(78926927,offer886)]
  | 12 => [(78926927,offer887)]
  | 13 => [(78926927,offer888)]
  | 14 => [(78914582,offer889),(10586,offer890),(1759,offer891)]
  | 15 => [(53401971,offer892),(13319278,offer893),(12205678,offer894)]
  | 16 => [(67174746,offer895),(11752181,offer896)]
  | 17 => [(78908413,offer897),(18514,offer898)]
  | 18 => [(78926927,offer899)]
  | 19 => [(78926927,offer900)]
  | 20 => [(78926927,offer901)]
  | 21 => [(78926927,offer902)]
  | 22 => [(78926927,offer903)]
  | 23 => [(78926927,offer904)]
  | 24 => [(78917086,offer905),(9841,offer906)]
  | 25 => [(78911391,offer907),(15537,offer908)]
  | 26 => [(54051782,offer909),(24875145,offer910)]
  | 27 => [(56353266,offer911),(22573661,offer912)]
  | 28 => [(5178,offer913),(78921749,offer914)]
  | 29 => [(55373500,offer915),(23553427,offer916)]
  | 30 => [(45423366,offer917),(33503561,offer918)]
  | 31 => [(1760523,offer919),(77166404,offer920)]
  | 32 => [(174022,offer921),(78752905,offer922)]
  | 33 => [(1184850,offer923),(77742077,offer924)]
  | 34 => [(1615,offer925),(78925312,offer926)]
  | 35 => [(51781448,offer927),(27145480,offer928)]
  | 36 => [(78926927,offer929)]
  | 37 => [(78926927,offer930)]
  | 38 => [(78926927,offer931)]
  | 39 => [(78926927,offer932)]
  | 40 => [(78926927,offer933)]
  | 41 => [(78926927,offer934)]
  | 42 => [(78926927,offer935)]
  | 43 => [(78926927,offer936)]
  | 44 => [(78926927,offer937)]
  | 45 => [(78926927,offer938)]
  | 46 => [(78926927,offer939)]
  | 47 => [(78926927,offer940)]
  | 48 => [(78926927,offer941)]
  | 49 => [(78926927,offer942)]
  | 50 => [(78926927,offer943)]
  | 51 => [(78926927,offer944)]
  | 52 => [(78926927,offer945)]
  | 53 => [(78926927,offer946)]
  | 54 => [(78926927,offer947)]
  | 55 => [(78926927,offer948)]
  | 56 => [(78926927,offer949)]
  | 57 => [(78926927,offer950)]
  | 58 => [(78926927,offer951)]
  | 59 => [(78926927,offer952)]
  | 60 => [(78926927,offer953)]
  | 61 => [(78926927,offer954)]
  | 62 => [(78926927,offer955)]
  | 63 => [(78926927,offer956)]
  | 64 => [(78926927,offer957),(1,offer958)]
  | 65 => [(120,offer959),(78926807,offer960)]
  | 66 => [(78926927,offer961)]
  | 67 => [(78926927,offer962)]
  | 68 => [(78926927,offer963)]
  | 69 => [(78926927,offer964)]
  | 70 => [(78926927,offer965)]
  | 71 => [(78926927,offer966)]
  | 72 => [(78926927,offer967)]
  | 73 => [(78926927,offer968)]
  | 74 => [(6882,offer969),(78920045,offer970)]
  | 75 => [(12187,offer971),(78914740,offer972)]
  | 76 => [(78926927,offer973)]
  | 77 => [(78926927,offer974)]
  | 78 => [(78926927,offer975)]
  | 79 => [(78926927,offer976)]
  | 80 => [(78926927,offer976)]
  | 81 => [(78926927,offer976)]
  | 82 => [(78926927,offer976)]
  | 83 => [(78926927,offer976)]
  | 84 => [(78926927,offer976)]
  | 85 => [(78926927,offer976)]
  | 86 => [(78926927,offer976)]
  | 87 => [(78926927,offer976)]
  | 88 => [(78926927,offer976)]
  | 89 => [(78926927,offer976)]
  | 90 => [(78926927,offer976)]
  | 91 => [(78926927,offer976)]
  | 92 => [(78926927,offer976)]
  | 93 => [(78926927,offer976)]
  | 94 => [(78926927,offer976)]
  | 95 => [(78926927,offer976)]
  | _ => []
def cut10 : Cut := ⟨10,78926927,fun b => orders10 b.val⟩

end
end Frankl.Compact.Data
