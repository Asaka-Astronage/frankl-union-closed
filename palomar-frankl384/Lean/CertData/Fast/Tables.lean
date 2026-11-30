module

public import CertData.Fast.Point
public import CertData.Fast.Height
public import CertData.Fast.Keys
public import CertData.Fast.Finite00
public import CertData.Fast.Finite01
public import CertData.Fast.Finite02
public import CertData.Fast.Finite03
public import CertData.Fast.Finite04
public import CertData.Fast.Finite05
public import CertData.Fast.Finite06
public import CertData.Fast.Finite07
public import CertData.Fast.Finite08
public import CertData.Fast.Finite09
public import CertData.Fast.Spectral00
public import CertData.Fast.Spectral01
public import CertData.Fast.Spectral02
public import CertData.Fast.Spectral03
public import CertData.Fast.Products00
public import CertData.Fast.Products01
public import CertData.Fast.Products02
public import CertData.Fast.Products03
public import CertData.Fast.Products04
public import CertData.Fast.Products05
public import CertData.Fast.Products06
public import CertData.Fast.Products07
public import CertData.Fast.Products08
public import CertData.Fast.Products09
public import CertData.Fast.Products10
public import CertData.Fast.Products11

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def quickPoint (n : ℕ) := if n<141 then pointTree n else pt n
def rowRaw (i d : ℕ) : ℕ := (if i < 70 then (if i < 35 then (if i < 17 then (if i < 8 then (if i < 4 then (if i < 2 then (if i < 1 then prodTree000 d else prodTree001 d) else (if i < 3 then prodTree002 d else prodTree003 d)) else (if i < 6 then (if i < 5 then prodTree004 d else prodTree005 d) else (if i < 7 then prodTree006 d else prodTree007 d))) else (if i < 12 then (if i < 10 then (if i < 9 then prodTree008 d else prodTree009 d) else (if i < 11 then prodTree010 d else prodTree011 d)) else (if i < 14 then (if i < 13 then prodTree012 d else prodTree013 d) else (if i < 15 then prodTree014 d else (if i < 16 then prodTree015 d else prodTree016 d))))) else (if i < 26 then (if i < 21 then (if i < 19 then (if i < 18 then prodTree017 d else prodTree018 d) else (if i < 20 then prodTree019 d else prodTree020 d)) else (if i < 23 then (if i < 22 then prodTree021 d else prodTree022 d) else (if i < 24 then prodTree023 d else (if i < 25 then prodTree024 d else prodTree025 d)))) else (if i < 30 then (if i < 28 then (if i < 27 then prodTree026 d else prodTree027 d) else (if i < 29 then prodTree028 d else prodTree029 d)) else (if i < 32 then (if i < 31 then prodTree030 d else prodTree031 d) else (if i < 33 then prodTree032 d else (if i < 34 then prodTree033 d else prodTree034 d)))))) else (if i < 52 then (if i < 43 then (if i < 39 then (if i < 37 then (if i < 36 then prodTree035 d else prodTree036 d) else (if i < 38 then prodTree037 d else prodTree038 d)) else (if i < 41 then (if i < 40 then prodTree039 d else prodTree040 d) else (if i < 42 then prodTree041 d else prodTree042 d))) else (if i < 47 then (if i < 45 then (if i < 44 then prodTree043 d else prodTree044 d) else (if i < 46 then prodTree045 d else prodTree046 d)) else (if i < 49 then (if i < 48 then prodTree047 d else prodTree048 d) else (if i < 50 then prodTree049 d else (if i < 51 then prodTree050 d else prodTree051 d))))) else (if i < 61 then (if i < 56 then (if i < 54 then (if i < 53 then prodTree052 d else prodTree053 d) else (if i < 55 then prodTree054 d else prodTree055 d)) else (if i < 58 then (if i < 57 then prodTree056 d else prodTree057 d) else (if i < 59 then prodTree058 d else (if i < 60 then prodTree059 d else prodTree060 d)))) else (if i < 65 then (if i < 63 then (if i < 62 then prodTree061 d else prodTree062 d) else (if i < 64 then prodTree063 d else prodTree064 d)) else (if i < 67 then (if i < 66 then prodTree065 d else prodTree066 d) else (if i < 68 then prodTree067 d else (if i < 69 then prodTree068 d else prodTree069 d))))))) else (if i < 105 then (if i < 87 then (if i < 78 then (if i < 74 then (if i < 72 then (if i < 71 then prodTree070 d else prodTree071 d) else (if i < 73 then prodTree072 d else prodTree073 d)) else (if i < 76 then (if i < 75 then prodTree074 d else prodTree075 d) else (if i < 77 then prodTree076 d else prodTree077 d))) else (if i < 82 then (if i < 80 then (if i < 79 then prodTree078 d else prodTree079 d) else (if i < 81 then prodTree080 d else prodTree081 d)) else (if i < 84 then (if i < 83 then prodTree082 d else prodTree083 d) else (if i < 85 then prodTree084 d else (if i < 86 then prodTree085 d else prodTree086 d))))) else (if i < 96 then (if i < 91 then (if i < 89 then (if i < 88 then prodTree087 d else prodTree088 d) else (if i < 90 then prodTree089 d else prodTree090 d)) else (if i < 93 then (if i < 92 then prodTree091 d else prodTree092 d) else (if i < 94 then prodTree093 d else (if i < 95 then prodTree094 d else prodTree095 d)))) else (if i < 100 then (if i < 98 then (if i < 97 then prodTree096 d else prodTree097 d) else (if i < 99 then prodTree098 d else prodTree099 d)) else (if i < 102 then (if i < 101 then prodTree100 d else prodTree101 d) else (if i < 103 then prodTree102 d else (if i < 104 then prodTree103 d else prodTree104 d)))))) else (if i < 123 then (if i < 114 then (if i < 109 then (if i < 107 then (if i < 106 then prodTree105 d else prodTree106 d) else (if i < 108 then prodTree107 d else prodTree108 d)) else (if i < 111 then (if i < 110 then prodTree109 d else prodTree110 d) else (if i < 112 then prodTree111 d else (if i < 113 then prodTree112 d else prodTree113 d)))) else (if i < 118 then (if i < 116 then (if i < 115 then prodTree114 d else prodTree115 d) else (if i < 117 then prodTree116 d else prodTree117 d)) else (if i < 120 then (if i < 119 then prodTree118 d else prodTree119 d) else (if i < 121 then prodTree120 d else (if i < 122 then prodTree121 d else prodTree122 d))))) else (if i < 132 then (if i < 127 then (if i < 125 then (if i < 124 then prodTree123 d else prodTree124 d) else (if i < 126 then prodTree125 d else prodTree126 d)) else (if i < 129 then (if i < 128 then prodTree127 d else prodTree128 d) else (if i < 130 then prodTree129 d else (if i < 131 then prodTree130 d else prodTree131 d)))) else (if i < 136 then (if i < 134 then (if i < 133 then prodTree132 d else prodTree133 d) else (if i < 135 then prodTree134 d else prodTree135 d)) else (if i < 138 then (if i < 137 then prodTree136 d else prodTree137 d) else (if i < 139 then prodTree138 d else (if i < 140 then prodTree139 d else prodTree140 d))))))))
def quickProduct (i j : ℕ) : ℚ := if i<141 ∧ j<141 then (rowRaw (min i j) (max i j-min i j):ℚ)/entScale else productLo i j
def quickFinite (k n : ℕ) : Node := if k<10 ∧ n<141 then match k with
  | 0 => Finite00Tree n
  | 1 => Finite01Tree n
  | 2 => Finite02Tree n
  | 3 => Finite03Tree n
  | 4 => Finite04Tree n
  | 5 => Finite05Tree n
  | 6 => Finite06Tree n
  | 7 => Finite07Tree n
  | 8 => Finite08Tree n
  | 9 => Finite09Tree n
  | _ => finiteNode k n
  else finiteNode k n
def quickSpectral (k n : ℕ) : Node := if k<4 ∧ n<141 then match k with
  | 0 => Spectral00Tree n
  | 1 => Spectral01Tree n
  | 2 => Spectral02Tree n
  | 3 => Spectral03Tree n
  | _ => spectralNode k n
  else spectralNode k n
def heightRaw (k b n : ℕ) : ℕ := match k,b with
  | 2, 0 => height2Stage0 n
  | 2, 1 => height2Stage1 n
  | 2, 2 => height2Stage2 n
  | 2, 3 => height2Stage3 n
  | 6, 0 => height6Stage0 n
  | 6, 1 => height6Stage1 n
  | 6, 2 => height6Stage2 n
  | 6, 3 => height6Stage3 n
  | 7, 0 => height7Stage0 n
  | 7, 1 => height7Stage1 n
  | 7, 2 => height7Stage2 n
  | 7, 3 => height7Stage3 n
  | 9, 0 => height9Stage0 n
  | 9, 1 => height9Stage1 n
  | 9, 2 => height9Stage2 n
  | 9, 3 => height9Stage3 n
  | 10, 0 => height10Stage0 n
  | 10, 1 => height10Stage1 n
  | 10, 2 => height10Stage2 n
  | 10, 3 => height10Stage3 n
  | 11, 0 => height11Stage0 n
  | 11, 1 => height11Stage1 n
  | 11, 2 => height11Stage2 n
  | 11, 3 => height11Stage3 n
  | _,_ => 0
def quickHeight (k b n : ℕ) : ℚ := if k<12 ∧ b<4 ∧ n<141 then (heightRaw k b n:ℚ)/10^11 else height k b n
def quickTables : Tables := {tables with point:=quickPoint, productLo:=quickProduct, height:=quickHeight, finite:=quickFinite, spectral:=quickSpectral}
def quickAmount (ps : List Port) : ℚ := (ps.map (fun v => v.factor * partialValue (value quickTables) v (quickBucket v.key))).sum
def quickChunk (b i c : ℕ) : Bool := (List.range (min 8 (141-(i+8*c)))).all (fun d => decide ((-4096:ℚ) ≤ quickAmount (wPorts b i (i+8*c+d))))

end Frankl.Certificate.Data.Fast
