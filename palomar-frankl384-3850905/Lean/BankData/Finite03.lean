module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Finite03
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -114698, [0], [0,0,0,-276,-238797,-1593,629], [], 0⟩]
def part01 : List Node := [
  ⟨1, -114688, [1], [8,3,1,-276,-238797,-1593,629], [], 0⟩]
def part02 : List Node := [
  ⟨10, -114611, [8], [67,28,8,-276,-238797,-1593,629], [], 0⟩]
def part03 : List Node := [
  ⟨100, -113985, [75], [608,251,67,-276,-238797,-1593,629], [], 0⟩]
def part04 : List Node := [
  ⟨500, -111648, [375], [2860,1179,317,-276,-238797,-1593,629], [], 0⟩]
def part05 : List Node := [
  ⟨1000, -109037, [750], [5560,2292,616,-276,-238797,-1593,629], [], 0⟩]
def part06 : List Node := [
  ⟨2000, -104242, [1500], [10788,4447,1196,-276,-238797,-1593,629], [], 0⟩]
def part07 : List Node := [
  ⟨4000, -95501, [3000], [20890,8611,2315,-276,-238797,-1593,629], [], 0⟩]
def part08 : List Node := [
  ⟨8000, -79896, [6000], [40365,16639,4474,-276,-238797,-1593,629], [], 0⟩]
def part09 : List Node := [
  ⟨13000, -66230, [9750], [63933,26353,7086,-8713,1080899,-2135,16971], [], 0⟩]
def part10 : List Node := [
  ⟨22000, 60, [16500], [105063,43308,11645,-1375810,866852,-90419,1927430], [], 0⟩]
def part11 : List Node := [
  ⟨32595, 132, [24446], [152102,62697,16859,-561130,840171,183066,465744], [], 0⟩]
def part12 : List Node := [
  ⟨130338, 1831, [97754], [555154,228837,61533,33438,845330,8142,61088], [], 0⟩]
def part13 : List Node := [
  ⟨293102, 8197, [219826], [1173038,483532,130018,622,96529,25,143], [], 0⟩]
def part14 : List Node := [
  ⟨520674, 23439, [390506], [1983400,817567,219837,622,96529,25,143], [], 0⟩]
def part15 : List Node := [
  ⟨812758, 52524, [609568], [2968864,1223780,329065,622,96529,25,143], [], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100898, [876729], [4114748,1696119,456073,622,96529,25,143], [], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174297, [1191640], [5408052,2229225,599421,622,96529,25,143], [], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278570, [1553890], [6836926,2818214,757795,622,96529,25,143], [], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419543, [1963006], [8390357,3458546,929975,622,96529,25,143], [], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602891, [2418456], [10057973,4145945,1114812,622,96529,25,143], [], 0⟩]
def part21 : List Node := [
  ⟨3892861, 834027, [2919646], [11829889,4876337,1311208,622,-331325,-818,-612], [], 0⟩]
def part22 : List Node := [
  ⟨4621229, 1118012, [3465922], [13696624,5645815,1518115,622,-331325,-818,-612], [], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1459467, [4056572], [15649021,6450602,1734516,622,-331325,-818,-612], [], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1861365, [4690826], [17678201,7287040,1959427,622,-331325,-818,-612], [], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2326643, [5367856], [19775513,8151562,2191890,622,-331325,-818,-612], [], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2859500, [6086781], [21932513,9040688,2430969,622,-331325,-818,-612], [], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3462144, [6846662], [24140925,9951006,2675746,622,-331325,-818,-612], [], 0⟩]
def part28 : List Node := [
  ⟨10000000, 4009778, [7500000], [25985510,10711353,2880197,622,-331325,-818,-612], [], 0⟩]
def part29 : List Node := [
  ⟨10195347, 4136076, [7646510], [26392634,10879171,2925322,622,-331325,-818,-612], [], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4882050, [8485281], [28679653,11821891,3178812,622,-331325,-818,-612], [], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5700054, [9361882], [30994120,12775926,3435345,622,-331325,-818,-612], [], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6589289, [10275169], [33328279,13738077,3694060,622,-331325,-818,-612], [], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7548159, [11223952], [35674471,14705189,3954108,622,-331325,-818,-612], [], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8574264, [12206995], [38025118,15674137,4214651,622,-331325,-818,-612], [], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9664397, [13223015], [40372719,16641830,4474856,622,-331325,-818,-612], [], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10814554, [14270687], [42709834,17605200,4733898,622,-331325,-818,-612], [], 0⟩]
def part37 : List Node := [
  ⟨20464860, 12019938, [15348645], [45029080,18561204,4990960,622,-331325,-818,-612], [], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13274977, [16455485], [47323118,19506818,5245228,622,-331325,-818,-612], [], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14573338, [17589763], [49584637,20439027,5495892,622,-331325,-818,-612], [], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15907956, [18750000], [51806354,21354829,5742144,622,-331325,-818,-612], [], 0⟩]
def part41 : List Node := [
  ⟨26579578, 17043343, [19934684], [53980990,22251225,5983177,-646,-363494,3176,590], [], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18141723, [21142269], [56101261,23125211,6218185,-646,-363494,3176,590], [], 0⟩]
def part43 : List Node := [
  ⟨29828242, 19251150, [22371181], [58159862,23973776,6446357,-646,-363494,3176,590], [], 0⟩]
def part44 : List Node := [
  ⟨31493092, 20365770, [23619819], [60149449,24793893,6666881,-646,-363494,3176,590], [], 0⟩]
def part45 : List Node := [
  ⟨33182072, 21479455, [24886554], [62062617,25582510,6878933,-646,-363494,3176,590], [], 0⟩]
def part46 : List Node := [
  ⟨34892979, 22585857, [26169734], [63891871,26336538,7081685,-646,-363494,3176,590], [], 0⟩]
def part47 : List Node := [
  ⟨36623583, 23678477, [27467687], [65629606,27052841,7274293,-646,-363494,3176,590], [], 0⟩]
def part48 : List Node := [
  ⟨38371627, 24750733, [28778720], [67268062,27728220,7455898,-646,-363494,3176,590], [], 0⟩]
def part49 : List Node := [
  ⟨40000000, 25717480, [30000000], [68686570,28312936,7613123,-646,-363494,3176,590], [], 0⟩]
def part50 : List Node := [
  ⟨40134833, 25796033, [30101125], [68799287,28359399,7625617,-646,-363494,3176,590], [], 0⟩]
def part51 : List Node := [
  ⟨41910900, 26807854, [31433175], [70215086,28942997,7782542,-646,-363494,3176,590], [], 0⟩]
def part52 : List Node := [
  ⟨43697514, 27779839, [32773136], [71506957,29475513,7925731,-646,-363494,3176,590], [], 0⟩]
def part53 : List Node := [
  ⟨45492346, 28705885, [34119260], [72666017,29953283,8054199,-646,-363494,3176,590], [], 0⟩]
def part54 : List Node := [
  ⟨47293055, 29580251, [35469791], [73682906,30372450,8166910,-646,-363494,3176,590], [], 0⟩]
def part55 : List Node := [
  ⟨49097293, 30397685, [36822970], [74547669,30728909,8262759,-646,-363494,3176,590], [], 0⟩]
def part56 : List Node := [
  ⟨50902707, 31153553, [38177030], [75249604,31018250,8340560,-646,-363494,3176,590], [], 0⟩]
def part57 : List Node := [
  ⟨52706945, 31844008, [39530209], [75777077,31235677,8399025,-646,-363494,3176,590], [], 0⟩]
def part58 : List Node := [
  ⟨54507654, 32466174, [40880740], [76117267,31375905,8436731,-646,-363494,3176,590], [], 0⟩]
def part59 : List Node := [
  ⟨55000000, 32624437, [41250000], [76175926,31400085,8443233,-646,-363494,3176,590], [], 0⟩]
def part60 : List Node := [
  ⟨56302486, 33018387, [42226864], [76255847,31433028,8452091,-646,-363494,3176,590], [], 0⟩]
def part61 : List Node := [
  ⟨58089100, 33459213, [40318241], [76258269,31621303,7984867,-646,-363494,3176,590], [], 0⟩]
def part62 : List Node := [
  ⟨59865167, 33824882, [37630651], [76258269,31838577,7401743,-646,-363494,3176,590], [], 0⟩]
def part63 : List Node := [
  ⟨60000000, 33849998, [37415292], [76258269,31855011,7355586,-646,-363494,3176,590], [], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34114360, [34780093], [76258269,32045145,6796955,-646,-363494,3176,590], [], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34124014, [34667676], [76258269,32052820,6773363,-646,-363494,3176,590], [], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34178982, [33998590], [76258269,32097793,6633330,-646,-363494,3176,590], [], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34292751, [32421992], [76258269,32199075,6305829,-646,-363494,3176,590], [], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34292752, [32421972], [76258269,32199076,6305825,-646,-363494,3176,590], [], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34292752, [32421970], [76258269,32199076,6305825,-646,-363494,3176,590], [], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34358168, [31358155], [76258269,32263817,6086683,-646,-363494,3176,590], [], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34425520, [30064998], [76258269,32338753,5822156,-3472,-251745,19524,3767], [], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34527714, [27585864], [76258269,32471358,5320250,-53768,1736614,310408,60300], [], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34633336, [23135873], [76258269,32675241,4434177,123928,679350,351401,-299151], [], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34628495, [22603188], [76258269,32696863,4329218,41408,652833,24369,-69918], [], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34641984, [21063098], [76258269,32756167,4026939,227836,695061,53709,-342739], [], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34657354, [17513071], [76258269,32875271,3336098,954651,881925,-40491,33130], [], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34646675, [15947846], [76258269,32920248,3033785,69131,874452,-30769,17613], [], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34653480, [15947802], [76258269,32920250,3033777,-114,-346676,442,-2983], [], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34653480, [15947798], [76258269,32920250,3033776,-114,-346676,442,-2983], [], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34654416, [15456523], [76258269,32933440,2939142,-5008,792189,10512,-444194], [], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34657354, [15045566], [76258269,32944137,2860068,-12324,976876,15214,-1321966], [], 0⟩]
def part82 : List Node := [
  ⟨70171758, 34657354, [8707955], [76258269,33071259,1648965,-118056,875840,-54998,-163378], [], 0⟩]
def part83 : List Node := [
  ⟨71000000, 34655673, [0], [76256420,33133570,0,405613,896084,-684168,-275193], [], 0⟩]
def part84 : List Node := [
  ⟨71810308, 34632788, [0], [76231239,33122629,0,652198,884723,-92285,-9495], [], 0⟩]
def part85 : List Node := [
  ⟨72958666, 34552973, [0], [76143346,33084439,0,-2963,1488400,-94322,-52255], [], 0⟩]
def part86 : List Node := [
  ⟨72958676, 34552972, [0], [76143345,33084439,0,-114,-331325,-818,-612], [], 0⟩]
def part87 : List Node := [
  ⟨72958677, 34552972, [0], [76143345,33084439,0,-114,-331325,-818,-612], [], 0⟩]
def part88 : List Node := [
  ⟨73420422, 34504662, [0], [76090097,33061302,0,-114,-331325,-818,-612], [], 0⟩]
def part89 : List Node := [
  ⟨75000000, 34265705, [0], [75826163,32946623,0,-114,96529,25,143], [], 0⟩]
def part90 : List Node := [
  ⟨76000000, 34052736, [0], [75590159,32844078,0,-114,96529,25,143], [], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33915034, [0], [75437169,32777604,0,-114,96529,25,143], [], 0⟩]
def part92 : List Node := [
  ⟨78000000, 33472915, [0], [74943853,32563257,0,-114,96529,25,143], [], 0⟩]
def part93 : List Node := [
  ⟨78059353, 33452420, [0], [74920905,32553286,0,-114,96529,25,143], [], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32878303, [0], [74275220,32272735,0,-114,96529,25,143], [], 0⟩]
def part95 : List Node := [
  ⟨80972418, 32193827, [0], [73498005,31935033,0,-114,96529,25,143], [], 0⟩]
def part96 : List Node := [
  ⟨81010864, 32173731, [0], [73475063,31925065,0,-114,96529,25,143], [], 0⟩]
def part97 : List Node := [
  ⟨81010874, 32173726, [0], [73475057,31925062,0,-114,96529,25,143], [], 0⟩]
def part98 : List Node := [
  ⟨81010875, 32173725, [0], [73475056,31925062,0,-114,96529,25,143], [], 0⟩]
def part99 : List Node := [
  ⟨82369314, 31400848, [0], [72587182,31539279,0,-114,96529,25,143], [], 0⟩]
def part100 : List Node := [
  ⟨83000000, 30998893, [0], [72121100,31336765,0,-114,96529,25,143], [], 0⟩]
def part101 : List Node := [
  ⟨83724007, 30501964, [0], [71540695,31084578,0,-114,96529,25,143], [], 0⟩]
def part102 : List Node := [
  ⟨85000000, 29528826, [0], [70390224,30584696,0,-114,96529,25,143], [], 0⟩]
def part103 : List Node := [
  ⟨85034730, 29500529, [0], [70356488,30570038,0,-114,96529,25,143], [], 0⟩]
def part104 : List Node := [
  ⟨86299775, 28400670, [0], [69032491,29994758,0,-114,96529,25,143], [], 0⟩]
def part105 : List Node := [
  ⟨87517491, 27207308, [0], [67566596,29357824,0,-114,96529,25,143], [], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25926167, [0], [65956623,28658287,0,-114,96529,25,143], [], 0⟩]
def part107 : List Node := [
  ⟨89804653, 24563801, [0], [64200298,27895161,0,-114,96529,25,143], [], 0⟩]
def part108 : List Node := [
  ⟨90871117, 23127606, [0], [62295202,27067393,0,-114,96529,25,143], [], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22944302, [0], [62047843,26959914,0,-114,96529,25,143], [], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21625845, [0], [60238731,26173851,0,-114,96529,25,143], [], 0⟩]
def part111 : List Node := [
  ⟨92100723, 21286256, [0], [59763898,25967535,0,-114,96529,25,143], [], 0⟩]
def part112 : List Node := [
  ⟨92100733, 21286241, [0], [59763875,25967526,0,-114,96529,25,143], [], 0⟩]
def part113 : List Node := [
  ⟨92100734, 21286239, [0], [59763873,25967525,0,-114,96529,25,143], [], 0⟩]
def part114 : List Node := [
  ⟨92842859, 20067670, [0], [58028020,25213293,0,-114,96529,25,143], [], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18463160, [0], [55659884,24184333,0,-114,96529,25,143], [], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16823350, [0], [53130698,23085397,0,-114,96529,25,143], [], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15977741, [0], [51778203,22497735,0,-114,96529,25,143], [], 0⟩]
def part118 : List Node := [
  ⟨95378771, 15160293, [0], [50436284,21914668,0,-114,96529,25,143], [], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13487121, [0], [47571728,20670013,0,-114,96529,25,143], [], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11818143, [0], [44531152,19348877,0,-114,96529,25,143], [], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10168968, [0], [41307391,17948146,0,-114,96529,25,143], [], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8556688, [0], [37891536,16463950,0,-114,96529,25,143], [], 0⟩]
def part123 : List Node := [
  ⟨98411147, 7000123, [0], [34272220,14891349,0,-114,96529,25,143], [], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5520213, [0], [30434582,13223888,0,-114,96529,25,143], [], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4140583, [0], [26358472,11452810,0,-114,96529,25,143], [], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2888470, [0], [22015246,9565669,0,-114,96529,25,143], [], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1796357, [0], [17361459,7543589,0,-114,96529,25,143], [], 0⟩]
def part128 : List Node := [
  ⟨99869662, 905122, [0], [12323787,5354711,0,-114,96529,25,143], [], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271644, [0], [6751403,2933498,0,-114,96529,25,143], [], 0⟩]
def part130 : List Node := [
  ⟨99978000, 192003, [0], [5676094,2466275,0,-114,96529,25,143], [], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120299, [0], [4492928,1952186,0,-114,96529,25,143], [], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77914, [0], [3615860,1571099,0,-114,96529,25,143], [], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41728, [0], [2646239,1149796,0,-114,96529,25,143], [], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22248, [0], [1932341,839606,0,-114,96529,25,143], [], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11814, [0], [1408292,611906,0,-114,96529,25,143], [], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6251, [0], [1024597,445189,0,-114,96529,25,143], [], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1407, [0], [486791,211512,0,-114,96529,25,143], [], 0⟩]
def part138 : List Node := [
  ⟨99999990, 159, [0], [166013,72133,0,-114,96529,25,143], [], 0⟩]
def part139 : List Node := [
  ⟨99999999, 13, [0], [56057,24357,0,-114,96529,25,143], [], 0⟩]
def part140 : List Node := [
  ⟨100000000, -5, [0], [0,0,0,-356133,856791,48715,380496], [], 0⟩]
def bank : Kernel := ⟨part00 ++ part01 ++ part02 ++ part03 ++ part04 ++ part05 ++ part06 ++ part07 ++ part08 ++ part09 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15 ++ part16 ++ part17 ++ part18 ++ part19 ++ part20 ++ part21 ++ part22 ++ part23 ++ part24 ++ part25 ++ part26 ++ part27 ++ part28 ++ part29 ++ part30 ++ part31 ++ part32 ++ part33 ++ part34 ++ part35 ++ part36 ++ part37 ++ part38 ++ part39 ++ part40 ++ part41 ++ part42 ++ part43 ++ part44 ++ part45 ++ part46 ++ part47 ++ part48 ++ part49 ++ part50 ++ part51 ++ part52 ++ part53 ++ part54 ++ part55 ++ part56 ++ part57 ++ part58 ++ part59 ++ part60 ++ part61 ++ part62 ++ part63 ++ part64 ++ part65 ++ part66 ++ part67 ++ part68 ++ part69 ++ part70 ++ part71 ++ part72 ++ part73 ++ part74 ++ part75 ++ part76 ++ part77 ++ part78 ++ part79 ++ part80 ++ part81 ++ part82 ++ part83 ++ part84 ++ part85 ++ part86 ++ part87 ++ part88 ++ part89 ++ part90 ++ part91 ++ part92 ++ part93 ++ part94 ++ part95 ++ part96 ++ part97 ++ part98 ++ part99 ++ part100 ++ part101 ++ part102 ++ part103 ++ part104 ++ part105 ++ part106 ++ part107 ++ part108 ++ part109 ++ part110 ++ part111 ++ part112 ++ part113 ++ part114 ++ part115 ++ part116 ++ part117 ++ part118 ++ part119 ++ part120 ++ part121 ++ part122 ++ part123 ++ part124 ++ part125 ++ part126 ++ part127 ++ part128 ++ part129 ++ part130 ++ part131 ++ part132 ++ part133 ++ part134 ++ part135 ++ part136 ++ part137 ++ part138 ++ part139 ++ part140, (1/10000000000000000), (1/1), false⟩
private theorem checked_part00 : part00.all (goodRow bank) = true := by decide +kernel
private theorem checked_part01 : part01.all (goodRow bank) = true := by decide +kernel
private theorem checked_part02 : part02.all (goodRow bank) = true := by decide +kernel
private theorem checked_part03 : part03.all (goodRow bank) = true := by decide +kernel
private theorem checked_part04 : part04.all (goodRow bank) = true := by decide +kernel
private theorem checked_part05 : part05.all (goodRow bank) = true := by decide +kernel
private theorem checked_part06 : part06.all (goodRow bank) = true := by decide +kernel
private theorem checked_part07 : part07.all (goodRow bank) = true := by decide +kernel
private theorem checked_part08 : part08.all (goodRow bank) = true := by decide +kernel
private theorem checked_part09 : part09.all (goodRow bank) = true := by decide +kernel
private theorem checked_part10 : part10.all (goodRow bank) = true := by decide +kernel
private theorem checked_part11 : part11.all (goodRow bank) = true := by decide +kernel
private theorem checked_part12 : part12.all (goodRow bank) = true := by decide +kernel
private theorem checked_part13 : part13.all (goodRow bank) = true := by decide +kernel
private theorem checked_part14 : part14.all (goodRow bank) = true := by decide +kernel
private theorem checked_part15 : part15.all (goodRow bank) = true := by decide +kernel
private theorem checked_part16 : part16.all (goodRow bank) = true := by decide +kernel
private theorem checked_part17 : part17.all (goodRow bank) = true := by decide +kernel
private theorem checked_part18 : part18.all (goodRow bank) = true := by decide +kernel
private theorem checked_part19 : part19.all (goodRow bank) = true := by decide +kernel
private theorem checked_part20 : part20.all (goodRow bank) = true := by decide +kernel
private theorem checked_part21 : part21.all (goodRow bank) = true := by decide +kernel
private theorem checked_part22 : part22.all (goodRow bank) = true := by decide +kernel
private theorem checked_part23 : part23.all (goodRow bank) = true := by decide +kernel
private theorem checked_part24 : part24.all (goodRow bank) = true := by decide +kernel
private theorem checked_part25 : part25.all (goodRow bank) = true := by decide +kernel
private theorem checked_part26 : part26.all (goodRow bank) = true := by decide +kernel
private theorem checked_part27 : part27.all (goodRow bank) = true := by decide +kernel
private theorem checked_part28 : part28.all (goodRow bank) = true := by decide +kernel
private theorem checked_part29 : part29.all (goodRow bank) = true := by decide +kernel
private theorem checked_part30 : part30.all (goodRow bank) = true := by decide +kernel
private theorem checked_part31 : part31.all (goodRow bank) = true := by decide +kernel
private theorem checked_part32 : part32.all (goodRow bank) = true := by decide +kernel
private theorem checked_part33 : part33.all (goodRow bank) = true := by decide +kernel
private theorem checked_part34 : part34.all (goodRow bank) = true := by decide +kernel
private theorem checked_part35 : part35.all (goodRow bank) = true := by decide +kernel
private theorem checked_part36 : part36.all (goodRow bank) = true := by decide +kernel
private theorem checked_part37 : part37.all (goodRow bank) = true := by decide +kernel
private theorem checked_part38 : part38.all (goodRow bank) = true := by decide +kernel
private theorem checked_part39 : part39.all (goodRow bank) = true := by decide +kernel
private theorem checked_part40 : part40.all (goodRow bank) = true := by decide +kernel
private theorem checked_part41 : part41.all (goodRow bank) = true := by decide +kernel
private theorem checked_part42 : part42.all (goodRow bank) = true := by decide +kernel
private theorem checked_part43 : part43.all (goodRow bank) = true := by decide +kernel
private theorem checked_part44 : part44.all (goodRow bank) = true := by decide +kernel
private theorem checked_part45 : part45.all (goodRow bank) = true := by decide +kernel
private theorem checked_part46 : part46.all (goodRow bank) = true := by decide +kernel
private theorem checked_part47 : part47.all (goodRow bank) = true := by decide +kernel
private theorem checked_part48 : part48.all (goodRow bank) = true := by decide +kernel
private theorem checked_part49 : part49.all (goodRow bank) = true := by decide +kernel
private theorem checked_part50 : part50.all (goodRow bank) = true := by decide +kernel
private theorem checked_part51 : part51.all (goodRow bank) = true := by decide +kernel
private theorem checked_part52 : part52.all (goodRow bank) = true := by decide +kernel
private theorem checked_part53 : part53.all (goodRow bank) = true := by decide +kernel
private theorem checked_part54 : part54.all (goodRow bank) = true := by decide +kernel
private theorem checked_part55 : part55.all (goodRow bank) = true := by decide +kernel
private theorem checked_part56 : part56.all (goodRow bank) = true := by decide +kernel
private theorem checked_part57 : part57.all (goodRow bank) = true := by decide +kernel
private theorem checked_part58 : part58.all (goodRow bank) = true := by decide +kernel
private theorem checked_part59 : part59.all (goodRow bank) = true := by decide +kernel
private theorem checked_part60 : part60.all (goodRow bank) = true := by decide +kernel
private theorem checked_part61 : part61.all (goodRow bank) = true := by decide +kernel
private theorem checked_part62 : part62.all (goodRow bank) = true := by decide +kernel
private theorem checked_part63 : part63.all (goodRow bank) = true := by decide +kernel
private theorem checked_part64 : part64.all (goodRow bank) = true := by decide +kernel
private theorem checked_part65 : part65.all (goodRow bank) = true := by decide +kernel
private theorem checked_part66 : part66.all (goodRow bank) = true := by decide +kernel
private theorem checked_part67 : part67.all (goodRow bank) = true := by decide +kernel
private theorem checked_part68 : part68.all (goodRow bank) = true := by decide +kernel
private theorem checked_part69 : part69.all (goodRow bank) = true := by decide +kernel
private theorem checked_part70 : part70.all (goodRow bank) = true := by decide +kernel
private theorem checked_part71 : part71.all (goodRow bank) = true := by decide +kernel
private theorem checked_part72 : part72.all (goodRow bank) = true := by decide +kernel
private theorem checked_part73 : part73.all (goodRow bank) = true := by decide +kernel
private theorem checked_part74 : part74.all (goodRow bank) = true := by decide +kernel
private theorem checked_part75 : part75.all (goodRow bank) = true := by decide +kernel
private theorem checked_part76 : part76.all (goodRow bank) = true := by decide +kernel
private theorem checked_part77 : part77.all (goodRow bank) = true := by decide +kernel
private theorem checked_part78 : part78.all (goodRow bank) = true := by decide +kernel
private theorem checked_part79 : part79.all (goodRow bank) = true := by decide +kernel
private theorem checked_part80 : part80.all (goodRow bank) = true := by decide +kernel
private theorem checked_part81 : part81.all (goodRow bank) = true := by decide +kernel
private theorem checked_part82 : part82.all (goodRow bank) = true := by decide +kernel
private theorem checked_part83 : part83.all (goodRow bank) = true := by decide +kernel
private theorem checked_part84 : part84.all (goodRow bank) = true := by decide +kernel
private theorem checked_part85 : part85.all (goodRow bank) = true := by decide +kernel
private theorem checked_part86 : part86.all (goodRow bank) = true := by decide +kernel
private theorem checked_part87 : part87.all (goodRow bank) = true := by decide +kernel
private theorem checked_part88 : part88.all (goodRow bank) = true := by decide +kernel
private theorem checked_part89 : part89.all (goodRow bank) = true := by decide +kernel
private theorem checked_part90 : part90.all (goodRow bank) = true := by decide +kernel
private theorem checked_part91 : part91.all (goodRow bank) = true := by decide +kernel
private theorem checked_part92 : part92.all (goodRow bank) = true := by decide +kernel
private theorem checked_part93 : part93.all (goodRow bank) = true := by decide +kernel
private theorem checked_part94 : part94.all (goodRow bank) = true := by decide +kernel
private theorem checked_part95 : part95.all (goodRow bank) = true := by decide +kernel
private theorem checked_part96 : part96.all (goodRow bank) = true := by decide +kernel
private theorem checked_part97 : part97.all (goodRow bank) = true := by decide +kernel
private theorem checked_part98 : part98.all (goodRow bank) = true := by decide +kernel
private theorem checked_part99 : part99.all (goodRow bank) = true := by decide +kernel
private theorem checked_part100 : part100.all (goodRow bank) = true := by decide +kernel
private theorem checked_part101 : part101.all (goodRow bank) = true := by decide +kernel
private theorem checked_part102 : part102.all (goodRow bank) = true := by decide +kernel
private theorem checked_part103 : part103.all (goodRow bank) = true := by decide +kernel
private theorem checked_part104 : part104.all (goodRow bank) = true := by decide +kernel
private theorem checked_part105 : part105.all (goodRow bank) = true := by decide +kernel
private theorem checked_part106 : part106.all (goodRow bank) = true := by decide +kernel
private theorem checked_part107 : part107.all (goodRow bank) = true := by decide +kernel
private theorem checked_part108 : part108.all (goodRow bank) = true := by decide +kernel
private theorem checked_part109 : part109.all (goodRow bank) = true := by decide +kernel
private theorem checked_part110 : part110.all (goodRow bank) = true := by decide +kernel
private theorem checked_part111 : part111.all (goodRow bank) = true := by decide +kernel
private theorem checked_part112 : part112.all (goodRow bank) = true := by decide +kernel
private theorem checked_part113 : part113.all (goodRow bank) = true := by decide +kernel
private theorem checked_part114 : part114.all (goodRow bank) = true := by decide +kernel
private theorem checked_part115 : part115.all (goodRow bank) = true := by decide +kernel
private theorem checked_part116 : part116.all (goodRow bank) = true := by decide +kernel
private theorem checked_part117 : part117.all (goodRow bank) = true := by decide +kernel
private theorem checked_part118 : part118.all (goodRow bank) = true := by decide +kernel
private theorem checked_part119 : part119.all (goodRow bank) = true := by decide +kernel
private theorem checked_part120 : part120.all (goodRow bank) = true := by decide +kernel
private theorem checked_part121 : part121.all (goodRow bank) = true := by decide +kernel
private theorem checked_part122 : part122.all (goodRow bank) = true := by decide +kernel
private theorem checked_part123 : part123.all (goodRow bank) = true := by decide +kernel
private theorem checked_part124 : part124.all (goodRow bank) = true := by decide +kernel
private theorem checked_part125 : part125.all (goodRow bank) = true := by decide +kernel
private theorem checked_part126 : part126.all (goodRow bank) = true := by decide +kernel
private theorem checked_part127 : part127.all (goodRow bank) = true := by decide +kernel
private theorem checked_part128 : part128.all (goodRow bank) = true := by decide +kernel
private theorem checked_part129 : part129.all (goodRow bank) = true := by decide +kernel
private theorem checked_part130 : part130.all (goodRow bank) = true := by decide +kernel
private theorem checked_part131 : part131.all (goodRow bank) = true := by decide +kernel
private theorem checked_part132 : part132.all (goodRow bank) = true := by decide +kernel
private theorem checked_part133 : part133.all (goodRow bank) = true := by decide +kernel
private theorem checked_part134 : part134.all (goodRow bank) = true := by decide +kernel
private theorem checked_part135 : part135.all (goodRow bank) = true := by decide +kernel
private theorem checked_part136 : part136.all (goodRow bank) = true := by decide +kernel
private theorem checked_part137 : part137.all (goodRow bank) = true := by decide +kernel
private theorem checked_part138 : part138.all (goodRow bank) = true := by decide +kernel
private theorem checked_part139 : part139.all (goodRow bank) = true := by decide +kernel
private theorem checked_part140 : part140.all (goodRow bank) = true := by decide +kernel
theorem accepted : valid bank baseGrid := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, ?_⟩
  rw [show bank.nodes = part00 ++ part01 ++ part02 ++ part03 ++ part04 ++ part05 ++ part06 ++ part07 ++ part08 ++ part09 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15 ++ part16 ++ part17 ++ part18 ++ part19 ++ part20 ++ part21 ++ part22 ++ part23 ++ part24 ++ part25 ++ part26 ++ part27 ++ part28 ++ part29 ++ part30 ++ part31 ++ part32 ++ part33 ++ part34 ++ part35 ++ part36 ++ part37 ++ part38 ++ part39 ++ part40 ++ part41 ++ part42 ++ part43 ++ part44 ++ part45 ++ part46 ++ part47 ++ part48 ++ part49 ++ part50 ++ part51 ++ part52 ++ part53 ++ part54 ++ part55 ++ part56 ++ part57 ++ part58 ++ part59 ++ part60 ++ part61 ++ part62 ++ part63 ++ part64 ++ part65 ++ part66 ++ part67 ++ part68 ++ part69 ++ part70 ++ part71 ++ part72 ++ part73 ++ part74 ++ part75 ++ part76 ++ part77 ++ part78 ++ part79 ++ part80 ++ part81 ++ part82 ++ part83 ++ part84 ++ part85 ++ part86 ++ part87 ++ part88 ++ part89 ++ part90 ++ part91 ++ part92 ++ part93 ++ part94 ++ part95 ++ part96 ++ part97 ++ part98 ++ part99 ++ part100 ++ part101 ++ part102 ++ part103 ++ part104 ++ part105 ++ part106 ++ part107 ++ part108 ++ part109 ++ part110 ++ part111 ++ part112 ++ part113 ++ part114 ++ part115 ++ part116 ++ part117 ++ part118 ++ part119 ++ part120 ++ part121 ++ part122 ++ part123 ++ part124 ++ part125 ++ part126 ++ part127 ++ part128 ++ part129 ++ part130 ++ part131 ++ part132 ++ part133 ++ part134 ++ part135 ++ part136 ++ part137 ++ part138 ++ part139 ++ part140 by rfl]
  simp only [List.all_append, checked_part00, checked_part01, checked_part02, checked_part03, checked_part04, checked_part05, checked_part06, checked_part07, checked_part08, checked_part09, checked_part10, checked_part11, checked_part12, checked_part13, checked_part14, checked_part15, checked_part16, checked_part17, checked_part18, checked_part19, checked_part20, checked_part21, checked_part22, checked_part23, checked_part24, checked_part25, checked_part26, checked_part27, checked_part28, checked_part29, checked_part30, checked_part31, checked_part32, checked_part33, checked_part34, checked_part35, checked_part36, checked_part37, checked_part38, checked_part39, checked_part40, checked_part41, checked_part42, checked_part43, checked_part44, checked_part45, checked_part46, checked_part47, checked_part48, checked_part49, checked_part50, checked_part51, checked_part52, checked_part53, checked_part54, checked_part55, checked_part56, checked_part57, checked_part58, checked_part59, checked_part60, checked_part61, checked_part62, checked_part63, checked_part64, checked_part65, checked_part66, checked_part67, checked_part68, checked_part69, checked_part70, checked_part71, checked_part72, checked_part73, checked_part74, checked_part75, checked_part76, checked_part77, checked_part78, checked_part79, checked_part80, checked_part81, checked_part82, checked_part83, checked_part84, checked_part85, checked_part86, checked_part87, checked_part88, checked_part89, checked_part90, checked_part91, checked_part92, checked_part93, checked_part94, checked_part95, checked_part96, checked_part97, checked_part98, checked_part99, checked_part100, checked_part101, checked_part102, checked_part103, checked_part104, checked_part105, checked_part106, checked_part107, checked_part108, checked_part109, checked_part110, checked_part111, checked_part112, checked_part113, checked_part114, checked_part115, checked_part116, checked_part117, checked_part118, checked_part119, checked_part120, checked_part121, checked_part122, checked_part123, checked_part124, checked_part125, checked_part126, checked_part127, checked_part128, checked_part129, checked_part130, checked_part131, checked_part132, checked_part133, checked_part134, checked_part135, checked_part136, checked_part137, checked_part138, checked_part139, checked_part140, Bool.and_self]
end Frankl.Grid.Finite03
#print axioms Frankl.Grid.Finite03.accepted
