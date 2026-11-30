module

public import Book
public import CompactData.Offers006
public import CompactData.Offers007
public import CompactData.Offers008
public import CompactData.Offers009
public import CompactData.Offers010
public import CompactData.Offers011
public import CompactData.Offers012

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders2 : ℕ → Bids
  | 2 => [(84045761,offer100)]
  | 3 => [(84045761,offer101)]
  | 4 => [(84045761,offer102)]
  | 5 => [(84045761,offer103)]
  | 6 => [(84045761,offer104)]
  | 7 => [(84045761,offer105)]
  | 8 => [(84045761,offer106)]
  | 9 => [(84045761,offer107)]
  | 10 => [(84045761,offer108)]
  | 11 => [(84045761,offer109)]
  | 12 => [(84045761,offer110)]
  | 13 => [(84045761,offer111)]
  | 14 => [(84040245,offer112),(4170,offer113),(1346,offer114)]
  | 15 => [(84021447,offer115),(12984,offer116),(11330,offer117)]
  | 16 => [(84045761,offer118)]
  | 17 => [(84045761,offer119)]
  | 18 => [(84045761,offer120)]
  | 19 => [(84045761,offer121)]
  | 20 => [(84045761,offer122)]
  | 21 => [(84045761,offer123)]
  | 22 => [(84045761,offer124)]
  | 23 => [(84045761,offer125)]
  | 24 => [(84040811,offer126),(4950,offer127)]
  | 25 => [(84039486,offer128),(6275,offer129)]
  | 26 => [(84034704,offer130),(11057,offer131)]
  | 27 => [(78527718,offer132),(5518043,offer133)]
  | 28 => [(43142902,offer134),(40902860,offer135)]
  | 29 => [(66770044,offer136),(17275717,offer137)]
  | 30 => [(60704163,offer138),(23341598,offer139)]
  | 31 => [(74152132,offer140),(9893629,offer141)]
  | 32 => [(56439618,offer142),(27606143,offer143)]
  | 33 => [(46106344,offer144),(37939418,offer145)]
  | 34 => [(1323,offer146),(29552342,offer147),(54492096,offer148)]
  | 35 => [(8582,offer149),(84032720,offer150),(4459,offer151)]
  | 36 => [(84045761,offer152)]
  | 37 => [(84045761,offer153)]
  | 38 => [(84045761,offer154)]
  | 39 => [(84045761,offer155)]
  | 40 => [(84045761,offer156)]
  | 41 => [(84045761,offer157)]
  | 42 => [(84045761,offer158)]
  | 43 => [(84045761,offer159)]
  | 44 => [(84045761,offer160)]
  | 45 => [(84045761,offer161)]
  | 46 => [(84045761,offer162)]
  | 47 => [(84045761,offer163)]
  | 48 => [(84045761,offer164)]
  | 49 => [(84045761,offer165)]
  | 50 => [(84045761,offer166)]
  | 51 => [(84045761,offer167)]
  | 52 => [(84045761,offer168)]
  | 53 => [(84045761,offer169)]
  | 54 => [(84045761,offer170)]
  | 55 => [(84045761,offer171)]
  | 56 => [(84045761,offer172)]
  | 57 => [(84045761,offer173)]
  | 58 => [(84045761,offer174)]
  | 59 => [(84045761,offer175)]
  | 60 => [(84045761,offer176)]
  | 61 => [(84045761,offer177)]
  | 62 => [(84045761,offer178)]
  | 63 => [(84045761,offer179)]
  | 64 => [(84045761,offer180)]
  | 65 => [(84045761,offer181)]
  | 66 => [(84045761,offer182)]
  | 67 => [(84045761,offer183)]
  | 68 => [(84045761,offer184)]
  | 69 => [(84045761,offer185)]
  | 70 => [(84045761,offer186)]
  | 71 => [(84045761,offer187)]
  | 72 => [(84045761,offer188)]
  | 73 => [(84045761,offer189)]
  | 74 => [(6101,offer190),(84039661,offer191)]
  | 75 => [(14086,offer192),(84031675,offer193)]
  | 76 => [(84045761,offer194)]
  | 77 => [(84045761,offer195)]
  | 78 => [(84045761,offer196)]
  | 79 => [(84045761,offer196)]
  | 80 => [(84045761,offer196)]
  | 81 => [(84045761,offer196)]
  | 82 => [(84045761,offer196)]
  | 83 => [(84045761,offer196)]
  | 84 => [(84045761,offer196)]
  | 85 => [(84045761,offer196)]
  | 86 => [(84045761,offer196)]
  | 87 => [(84045761,offer196)]
  | 88 => [(84045761,offer196)]
  | 89 => [(84045761,offer196)]
  | 90 => [(84045761,offer196)]
  | 91 => [(84045761,offer196)]
  | 92 => [(84045761,offer196)]
  | 93 => [(84045761,offer196)]
  | 94 => [(84045761,offer196)]
  | 95 => [(84045761,offer196)]
  | _ => []
def cut2 : Cut := ⟨2,84045761,fun b => orders2 b.val⟩

end
end Frankl.Compact.Data
