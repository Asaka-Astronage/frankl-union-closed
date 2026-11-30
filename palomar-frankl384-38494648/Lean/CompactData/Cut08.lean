module

public import Book
public import CompactData.Offers043
public import CompactData.Offers044
public import CompactData.Offers045
public import CompactData.Offers046
public import CompactData.Offers047
public import CompactData.Offers048
public import CompactData.Offers049

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders8 : ℕ → Bids
  | 8 => [(76030465,offer696)]
  | 9 => [(76030465,offer697)]
  | 10 => [(76030465,offer698)]
  | 11 => [(76030465,offer699)]
  | 12 => [(76030465,offer700)]
  | 13 => [(76030465,offer701)]
  | 14 => [(76019470,offer702),(9242,offer703),(1753,offer704)]
  | 15 => [(49447519,offer705),(9034736,offer706),(17548210,offer707)]
  | 16 => [(69672921,offer708),(6357544,offer709)]
  | 17 => [(76015178,offer710),(15287,offer711)]
  | 18 => [(76030465,offer712)]
  | 19 => [(76030465,offer713)]
  | 20 => [(76030465,offer714)]
  | 21 => [(76030465,offer715)]
  | 22 => [(76030465,offer716)]
  | 23 => [(76030465,offer717)]
  | 24 => [(76020752,offer718),(9713,offer719)]
  | 25 => [(74499686,offer720),(1530779,offer721)]
  | 26 => [(62162567,offer722),(13867898,offer723)]
  | 27 => [(14453,offer724),(76016012,offer725)]
  | 28 => [(50152591,offer726),(25877874,offer727)]
  | 29 => [(56598930,offer728),(19431535,offer729)]
  | 30 => [(49657857,offer730),(26372608,offer731)]
  | 31 => [(1017002,offer732),(75013463,offer733)]
  | 32 => [(139767,offer734),(75890698,offer735)]
  | 33 => [(20248,offer736),(76010217,offer737)]
  | 34 => [(1392,offer738),(1367938,offer739),(74661135,offer740)]
  | 35 => [(35382030,offer741),(40630984,offer742),(17450,offer743)]
  | 36 => [(76030465,offer744)]
  | 37 => [(76030465,offer745)]
  | 38 => [(76030465,offer746)]
  | 39 => [(76030465,offer747)]
  | 40 => [(76030465,offer748)]
  | 41 => [(76030465,offer749)]
  | 42 => [(76030465,offer750)]
  | 43 => [(76030465,offer751)]
  | 44 => [(76030465,offer752)]
  | 45 => [(76030465,offer753)]
  | 46 => [(76030465,offer754)]
  | 47 => [(76030465,offer755)]
  | 48 => [(76030465,offer756)]
  | 49 => [(76030465,offer757)]
  | 50 => [(76030465,offer758)]
  | 51 => [(76030465,offer759)]
  | 52 => [(76030465,offer760)]
  | 53 => [(76030465,offer761)]
  | 54 => [(76030465,offer762)]
  | 55 => [(76030465,offer763)]
  | 56 => [(76030465,offer764)]
  | 57 => [(76030465,offer765)]
  | 58 => [(76030465,offer766)]
  | 59 => [(76030465,offer767)]
  | 60 => [(76030465,offer768)]
  | 61 => [(76030465,offer769)]
  | 62 => [(76030465,offer770)]
  | 63 => [(76030465,offer771)]
  | 64 => [(76030464,offer772),(1,offer773)]
  | 65 => [(118,offer774),(76030347,offer775)]
  | 66 => [(76030465,offer776)]
  | 67 => [(76030465,offer777)]
  | 68 => [(76030465,offer778)]
  | 69 => [(76030465,offer779)]
  | 70 => [(76030465,offer780)]
  | 71 => [(76030465,offer781)]
  | 72 => [(76030465,offer782)]
  | 73 => [(76030465,offer783)]
  | 74 => [(6643,offer784),(76023822,offer785)]
  | 75 => [(12603,offer786),(76017862,offer787)]
  | 76 => [(76030465,offer788)]
  | 77 => [(76030465,offer789)]
  | 78 => [(76030465,offer790)]
  | 79 => [(76030465,offer790)]
  | 80 => [(76030465,offer790)]
  | 81 => [(76030465,offer790)]
  | 82 => [(76030465,offer790)]
  | 83 => [(76030465,offer790)]
  | 84 => [(76030465,offer790)]
  | 85 => [(76030465,offer790)]
  | 86 => [(76030465,offer790)]
  | 87 => [(76030465,offer790)]
  | 88 => [(76030465,offer790)]
  | 89 => [(76030465,offer790)]
  | 90 => [(76030465,offer790)]
  | 91 => [(76030465,offer790)]
  | 92 => [(76030465,offer790)]
  | 93 => [(76030465,offer790)]
  | 94 => [(76030465,offer790)]
  | 95 => [(76030465,offer790)]
  | _ => []
def cut8 : Cut := ⟨8,76030465,fun b => orders8 b.val⟩

end
end Frankl.Compact.Data
