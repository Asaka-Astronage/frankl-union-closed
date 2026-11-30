module

public import Book
public import CompactData.Offers037
public import CompactData.Offers038
public import CompactData.Offers039
public import CompactData.Offers040
public import CompactData.Offers041
public import CompactData.Offers042
public import CompactData.Offers043

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders7 : ℕ → Bids
  | 7 => [(74644715,offer596)]
  | 8 => [(74644715,offer597)]
  | 9 => [(74644715,offer598)]
  | 10 => [(74644715,offer599)]
  | 11 => [(74644715,offer600)]
  | 12 => [(74644715,offer601)]
  | 13 => [(74644715,offer602)]
  | 14 => [(74628132,offer603),(14821,offer604),(1762,offer605)]
  | 15 => [(53176362,offer606),(6290638,offer607),(15177715,offer608)]
  | 16 => [(68730190,offer609),(5914525,offer610)]
  | 17 => [(73162224,offer611),(1482491,offer612)]
  | 18 => [(74628233,offer613),(16482,offer614)]
  | 19 => [(74633344,offer615),(11371,offer616)]
  | 20 => [(74634975,offer617),(9740,offer618)]
  | 21 => [(74636507,offer619),(8208,offer620)]
  | 22 => [(74630554,offer621),(14161,offer622)]
  | 23 => [(74625355,offer623),(19360,offer624)]
  | 24 => [(74627081,offer625),(17634,offer626)]
  | 25 => [(72607023,offer627),(2037692,offer628)]
  | 26 => [(55222125,offer629),(19422590,offer630)]
  | 27 => [(41874625,offer631),(32770090,offer632)]
  | 28 => [(52829585,offer633),(21815130,offer634)]
  | 29 => [(36222154,offer635),(38422561,offer636)]
  | 30 => [(50711089,offer637),(23933626,offer638)]
  | 31 => [(32282710,offer639),(42362005,offer640)]
  | 32 => [(11706,offer641),(74633009,offer642)]
  | 33 => [(9245,offer643),(74635470,offer644)]
  | 34 => [(1329,offer645),(1310336,offer646),(73333050,offer647)]
  | 35 => [(27391419,offer648),(47235159,offer649),(18136,offer650)]
  | 36 => [(74644715,offer651)]
  | 37 => [(74644715,offer652)]
  | 38 => [(74644715,offer653)]
  | 39 => [(74644715,offer654)]
  | 40 => [(74644715,offer655)]
  | 41 => [(74644715,offer656)]
  | 42 => [(74644715,offer657)]
  | 43 => [(74644715,offer658)]
  | 44 => [(74644715,offer659)]
  | 45 => [(74644715,offer660)]
  | 46 => [(74644715,offer661)]
  | 47 => [(74644715,offer662)]
  | 48 => [(74644715,offer663)]
  | 49 => [(74644715,offer664)]
  | 50 => [(74644715,offer665)]
  | 51 => [(74644715,offer666)]
  | 52 => [(74644715,offer667)]
  | 53 => [(74644715,offer668)]
  | 54 => [(74644715,offer669)]
  | 55 => [(74644715,offer670)]
  | 56 => [(74644715,offer671)]
  | 57 => [(74644715,offer672)]
  | 58 => [(74644715,offer673)]
  | 59 => [(74644715,offer674)]
  | 60 => [(74644715,offer675)]
  | 61 => [(74644715,offer676)]
  | 62 => [(74644715,offer677)]
  | 63 => [(74644715,offer678)]
  | 64 => [(74644715,offer679)]
  | 65 => [(74644715,offer680)]
  | 66 => [(74644715,offer681)]
  | 67 => [(74644715,offer682)]
  | 68 => [(74644715,offer683)]
  | 69 => [(74644715,offer684)]
  | 70 => [(74644715,offer685)]
  | 71 => [(74644715,offer686)]
  | 72 => [(74644715,offer687)]
  | 73 => [(74644715,offer688)]
  | 74 => [(6551,offer689),(74638163,offer690)]
  | 75 => [(12841,offer691),(74631874,offer692)]
  | 76 => [(74644715,offer693)]
  | 77 => [(74644715,offer694)]
  | 78 => [(74644715,offer695)]
  | 79 => [(74644715,offer695)]
  | 80 => [(74644715,offer695)]
  | 81 => [(74644715,offer695)]
  | 82 => [(74644715,offer695)]
  | 83 => [(74644715,offer695)]
  | 84 => [(74644715,offer695)]
  | 85 => [(74644715,offer695)]
  | 86 => [(74644715,offer695)]
  | 87 => [(74644715,offer695)]
  | 88 => [(74644715,offer695)]
  | 89 => [(74644715,offer695)]
  | 90 => [(74644715,offer695)]
  | 91 => [(74644715,offer695)]
  | 92 => [(74644715,offer695)]
  | 93 => [(74644715,offer695)]
  | 94 => [(74644715,offer695)]
  | 95 => [(74644715,offer695)]
  | _ => []
def cut7 : Cut := ⟨7,74644715,fun b => orders7 b.val⟩

end
end Frankl.Compact.Data
