module

public import Book
public import CompactData.Offers018
public import CompactData.Offers019
public import CompactData.Offers020
public import CompactData.Offers021
public import CompactData.Offers022
public import CompactData.Offers023
public import CompactData.Offers024

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders4 : ℕ → Bids
  | 4 => [(72131926,offer293)]
  | 5 => [(72131926,offer294)]
  | 6 => [(72131926,offer295)]
  | 7 => [(72131926,offer296)]
  | 8 => [(72131926,offer297)]
  | 9 => [(72131926,offer298)]
  | 10 => [(72131926,offer299)]
  | 11 => [(72131926,offer300)]
  | 12 => [(72131926,offer301)]
  | 13 => [(72131926,offer302)]
  | 14 => [(72123886,offer303),(6278,offer304),(1762,offer305)]
  | 15 => [(55551956,offer306),(1703138,offer307),(14876832,offer308)]
  | 16 => [(72117715,offer309),(14211,offer310)]
  | 17 => [(72123025,offer311),(8901,offer312)]
  | 18 => [(72125083,offer313),(6844,offer314)]
  | 19 => [(72126101,offer315),(5825,offer316)]
  | 20 => [(72131926,offer317)]
  | 21 => [(72131926,offer318)]
  | 22 => [(72125249,offer319),(6678,offer320)]
  | 23 => [(72124187,offer321),(7739,offer322)]
  | 24 => [(72124378,offer323),(7549,offer324)]
  | 25 => [(72120956,offer325),(10970,offer326)]
  | 26 => [(67943042,offer327),(4188885,offer328)]
  | 27 => [(58904663,offer329),(13227263,offer330)]
  | 28 => [(46041254,offer331),(26090672,offer332)]
  | 29 => [(4106,offer333),(72127820,offer334)]
  | 30 => [(48195551,offer335),(23936375,offer336)]
  | 31 => [(51754131,offer337),(20377795,offer338)]
  | 32 => [(35210315,offer339),(36921611,offer340)]
  | 33 => [(27272816,offer341),(44859111,offer342)]
  | 34 => [(1174,offer343),(1132169,offer344),(70998583,offer345)]
  | 35 => [(393726,offer346),(71719817,offer347),(18383,offer348)]
  | 36 => [(72131926,offer349)]
  | 37 => [(72131926,offer350)]
  | 38 => [(72131926,offer351)]
  | 39 => [(72131926,offer352)]
  | 40 => [(72131926,offer353)]
  | 41 => [(72131926,offer354)]
  | 42 => [(72131926,offer355)]
  | 43 => [(72131926,offer356)]
  | 44 => [(72131926,offer357)]
  | 45 => [(72131926,offer358)]
  | 46 => [(72131926,offer359)]
  | 47 => [(72131926,offer360)]
  | 48 => [(72131926,offer361)]
  | 49 => [(72131926,offer362)]
  | 50 => [(72131926,offer363)]
  | 51 => [(72131926,offer364)]
  | 52 => [(72131926,offer365)]
  | 53 => [(72131926,offer366)]
  | 54 => [(72131926,offer367)]
  | 55 => [(72131926,offer368)]
  | 56 => [(72131926,offer369)]
  | 57 => [(72131926,offer370)]
  | 58 => [(72131926,offer371)]
  | 59 => [(72131926,offer372)]
  | 60 => [(72131926,offer373)]
  | 61 => [(72131926,offer374)]
  | 62 => [(72131926,offer375)]
  | 63 => [(72131926,offer376)]
  | 64 => [(72131926,offer377)]
  | 65 => [(72131926,offer378)]
  | 66 => [(72131926,offer379)]
  | 67 => [(72131926,offer380)]
  | 68 => [(72131926,offer381)]
  | 69 => [(72131926,offer382)]
  | 70 => [(72131926,offer383)]
  | 71 => [(72131926,offer384)]
  | 72 => [(72131926,offer385)]
  | 73 => [(72131926,offer386)]
  | 74 => [(11827,offer387),(72120099,offer388)]
  | 75 => [(53415999,offer389),(18715927,offer390)]
  | 76 => [(72131926,offer391)]
  | 77 => [(72131926,offer392)]
  | 78 => [(72131926,offer393)]
  | 79 => [(72131926,offer393)]
  | 80 => [(72131926,offer393)]
  | 81 => [(72131926,offer393)]
  | 82 => [(72131926,offer393)]
  | 83 => [(72131926,offer393)]
  | 84 => [(72131926,offer393)]
  | 85 => [(72131926,offer393)]
  | 86 => [(72131926,offer393)]
  | 87 => [(72131926,offer393)]
  | 88 => [(72131926,offer393)]
  | 89 => [(72131926,offer393)]
  | 90 => [(72131926,offer393)]
  | 91 => [(72131926,offer393)]
  | 92 => [(72131926,offer393)]
  | 93 => [(72131926,offer393)]
  | 94 => [(72131926,offer393)]
  | 95 => [(72131926,offer393)]
  | _ => []
def cut4 : Cut := ⟨4,72131926,fun b => orders4 b.val⟩

end
end Frankl.Compact.Data
