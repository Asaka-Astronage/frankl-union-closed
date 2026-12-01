module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Finite00
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -76651, [0], [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part01 : List Node := [
  ⟨1, -76643, [1], [0,11,4,7,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part02 : List Node := [
  ⟨10, -76588, [8], [3,94,31,60,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part03 : List Node := [
  ⟨100, -76158, [75], [24,854,281,540,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part04 : List Node := [
  ⟨500, -74646, [375], [114,4017,1324,2541,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part05 : List Node := [
  ⟨1000, -73026, [750], [221,7807,2573,4938,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part06 : List Node := [
  ⟨2000, -70159, [1500], [430,15148,4993,9582,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part07 : List Node := [
  ⟨4000, -65150, [3000], [832,29335,9668,18556,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part08 : List Node := [
  ⟨8000, -56552, [6000], [1608,56681,18681,35854,0,0,0,0,0,0,0,0,0,0,0,0,0,-5766,5729], [], 0⟩]
def part09 : List Node := [
  ⟨13000, -47255, [9750], [2547,89775,29589,56788,0,0,0,0,0,0,0,0,0,0,0,0,0,-10808,15011], [], 0⟩]
def part10 : List Node := [
  ⟨22000, -31602, [16500], [4185,147531,48624,93322,0,0,0,0,0,0,0,0,0,0,0,0,0,-278641,13391], [], 0⟩]
def part11 : List Node := [
  ⟨32595, 133, [24446], [6059,213584,70395,135104,0,0,0,0,0,0,0,0,0,0,0,0,0,-1438749,-496871], [], 0⟩]
def part12 : List Node := [
  ⟨130338, 1832, [97754], [22116,779557,256931,493113,0,0,0,0,0,0,0,0,0,0,0,0,0,10709,28798], [], 0⟩]
def part13 : List Node := [
  ⟨293102, 8196, [219826], [46731,1647201,542895,1041946,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part14 : List Node := [
  ⟨520674, 23440, [390506], [79013,2785126,917940,1761747,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part15 : List Node := [
  ⟨812758, 52525, [609568], [118272,4168934,1374025,2637083,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100899, [876729], [163921,5778005,1904353,3654909,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174298, [1191640], [215442,7594085,2502909,4803682,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278571, [1553890], [272365,9600537,3164209,6072874,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419544, [1963006], [334250,11781893,3883154,7452703,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602892, [2418456], [400683,14123590,4654946,8933956,0,0,0,0,0,0,0,0,0,0,0,0,0,1131,-159], [], 0⟩]
def part21 : List Node := [
  ⟨3892861, 772687, [2919646], [471271,16611748,5475010,10507855,-27,-2,0,-3,-9,-2,87003,0,-173555,-526676,-32575,44262,-5335,1130,-158], [], 0⟩]
def part22 : List Node := [
  ⟨4621229, 992409, [3465922], [545637,19233051,6338956,12165975,-28,-1,0,-3,-8,-2,312193,0,-383188,-977217,-37412,39974,-4217,1130,-158], [], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1295680, [4056572], [623416,21974643,7242548,13900184,-27,-1,0,-2,-7,-1,496786,0,-624231,-1608837,-62702,66730,-7058,1130,-158], [], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1689824, [4690826], [704253,24824055,8181677,15702596,-25,0,0,-2,-6,-1,617143,0,-916065,-2538439,-122108,145458,-16485,1130,-158], [], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2126631, [5367856], [787804,27769139,9152337,17565525,-22,0,0,-2,-5,-1,428114,0,-852240,-2626187,-167219,228822,-28066,1130,-158], [], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2775481, [6086781], [873733,30798038,10150621,19481473,-19,0,0,-2,-5,-1,366148,0,-3884223,-2481050,1043634,-1726227,360428,1130,-158], [], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3415692, [6846662], [961710,33899131,11172700,21443086,-16,0,0,-1,-4,-1,495169,-1,-5640432,-486826,-35018,1720377,-607986,1130,-158], [], 0⟩]
def part28 : List Node := [
  ⟨10000000, 3945838, [7500000], [1035194,36489331,12026395,23081532,-13,0,0,-1,-3,-1,882480,0,-5544030,1870214,-1036849,-216365,712492,1130,-158], [], 0⟩]
def part29 : List Node := [
  ⟨10195347, 3994962, [7646510], [1051413,37061021,12214817,23443158,-10,0,0,-1,-2,0,1730103,0,-3626670,2833392,235937,-1476065,-649359,1130,-158], [], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4727655, [8485281], [1142521,40272495,13273276,25474594,-6,0,0,-1,-2,0,3480173,0,-518118,1684858,991129,1883089,433440,1130,-158], [], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5725058, [9361882], [1234724,43522513,14344438,27530411,-3,0,0,0,-1,0,7044356,1,2750216,-699907,-419731,-636285,-112260,1130,-158], [], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6619833, [10275169], [1327710,46800181,15424714,29603719,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7584665, [11223952], [1421176,50094747,16510558,31687715,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8612279, [12206995], [1514820,42193542,17598465,33775669,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9713401, [13223015], [1608342,42193542,18684962,35860916,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10871192, [14270687], [1701447,42193542,19766606,37936850,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part37 : List Node := [
  ⟨20464860, 12083379, [15348645], [1793839,42193542,20839980,39996912,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13346523, [16455485], [1885228,42193542,21901687,42034582,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14652635, [17589763], [1975321,42193542,22948345,44043368,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15995120, [18750000], [2063828,42193542,23976581,46016800,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part41 : List Node := [
  ⟨26579578, 17366134, [19934684], [2150460,42193542,24983028,47948412,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18757144, [21142269], [2234926,42193542,25964314,49831734,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part43 : List Node := [
  ⟨29828242, 20158964, [22371181], [2316935,42193542,26917058,51660279,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part44 : List Node := [
  ⟨31493092, 21461604, [23619819], [2396195,42193542,23316764,53427523,3,0,0,0,1,0,-7044356,-1,-2750216,699907,419731,636285,112260,1130,-158], [], 0⟩]
def part45 : List Node := [
  ⟨33182072, 22753437, [24886554], [2472410,42193542,23316764,55126887,6,0,0,1,1,0,-3480173,0,518118,-1684858,-991129,-1883089,-433440,1130,-158], [], 0⟩]
def part46 : List Node := [
  ⟨34892979, 24185822, [26169734], [2545283,42193542,23316764,56751715,9,0,0,1,2,0,-1730103,0,3626670,-2833392,-235937,1476065,649359,1130,-158], [], 0⟩]
def part47 : List Node := [
  ⟨36623583, 25536586, [27467687], [2614510,42193542,23316764,58295252,12,0,0,1,3,1,-882480,0,5544030,-1870214,1036849,216365,-712492,1130,-158], [], 0⟩]
def part48 : List Node := [
  ⟨38371627, 26826146, [28778720], [2679781,42193542,23316764,59750604,16,0,0,1,4,1,-495169,1,5640432,486826,35018,-1720377,607986,1130,-158], [], 0⟩]
def part49 : List Node := [
  ⟨40000000, 27843009, [30000000], [2736291,42193542,23316764,61010588,19,0,0,2,4,1,-366148,0,3884223,2481050,-1043634,1726227,-360428,1130,-158], [], 0⟩]
def part50 : List Node := [
  ⟨40134833, 27761621, [30101125], [2740781,42193542,23316764,61110709,22,0,0,2,5,1,-428110,0,852233,2626164,167218,-228821,28066,1130,-158], [], 0⟩]
def part51 : List Node := [
  ⟨41910900, 29171854, [31433175], [2797183,42193542,23316764,62368287,5569632,-2607416,-14,-919841,290522,-12129,-428114,0,852240,2626186,167219,-228822,28066,1130,-158], [], 0⟩]
def part52 : List Node := [
  ⟨43697514, 30473203, [32773136], [2848648,42193542,23316764,63515786,4394761,308782,2,1010649,-1315483,92524,1,-9898899,1,0,0,0,0,1130,-158], [], 0⟩]
def part53 : List Node := [
  ⟨45492346, 30907355, [34119260], [2894822,42193542,23316764,64545318,1978620,200088,1,835248,1393134,-267461,-428111,0,852234,2626169,167218,-228821,28066,1130,-158], [], 0⟩]
def part54 : List Node := [
  ⟨47293055, 31611544, [35469791], [2935332,42193542,23316764,65448565,39252,-554508,-3,48806,-16666,-7222,-50270,0,112456,322960,18961,-28039,3053,1130,-158], [], 0⟩]
def part55 : List Node := [
  ⟨49097293, 33119948, [36822970], [2969782,42193542,23316764,66216687,0,-17,11737224,0,0,0,-106258,0,237191,702580,42137,-58096,6726,1130,-158], [], 0⟩]
def part56 : List Node := [
  ⟨50902707, 33180257, [38177030], [2997745,42193542,23316764,66840178,319456,99206,1,297054,1371634,329872,-106258,0,237191,702578,42137,-58095,6726,1130,-158], [], 0⟩]
def part57 : List Node := [
  ⟨52706945, 33779273, [39530209], [3018758,42193542,23316764,67308704,-1134419,141007,1,-205309,-527526,-87489,-106258,0,237191,702578,42137,-58095,6726,1130,-158], [], 0⟩]
def part58 : List Node := [
  ⟨54507654, 34177339, [40880740], [3032310,42193542,23316764,67610877,-17,-8,0,-1,-5,-1,31895,0,-65740,-192446,-11353,16194,-1805,1130,-158], [], 0⟩]
def part59 : List Node := [
  ⟨55000000, 34270841, [41250000], [3034647,42193542,23316764,67662981,124560,22771,1,-15948,-1514,-483,61,0,-122,-372,-23,31,-4,1130,-158], [], 0⟩]
def part60 : List Node := [
  ⟨56302486, 34655153, [42226864], [3037831,42193542,23316764,67733970,2425842,5324594,29,-535383,152887,-5833,6165,0,-12896,-38895,-2382,3244,-386,1130,-158], [], 0⟩]
def part61 : List Node := [
  ⟨58089100, 34636608, [40318241], [2869903,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,234842,-1256918], [], 0⟩]
def part62 : List Node := [
  ⟨59865167, 34657355, [37630651], [2660317,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,253719,-1264251], [], 0⟩]
def part63 : List Node := [
  ⟨60000000, 34657355, [37415292], [2643728,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,206328,-695937], [], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34657355, [34780093], [2442946,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,156895,-399865], [], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34657355, [34667676], [2434467,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,146142,-311574], [], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34657355, [33998590], [2384136,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,137661,-249032], [], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34657355, [32421992], [2266426,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,129846,-191394], [], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34657355, [32421972], [2266425,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,10532,-273], [], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34657355, [32421970], [2266425,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,126726,-175212], [], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34657355, [31358155], [2187661,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,109634,-39978], [], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34657355, [30064998], [2092586,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,24719,303383], [], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34657355, [27585864], [1912192,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,251153,526685], [], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34657355, [23135873], [1593721,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,-141088,1552699], [], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34657355, [22603188], [1555998,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,169958,2229705], [], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34596402, [21063098], [1447353,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,-159690,356764], [], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34502559, [17513071], [1199053,42193542,23316764,67736122,0,0,0,0,0,0,0,0,0,0,0,0,0,-6724,10477], [], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34449559, [15947846], [1090396,42193542,23316764,67736122,-124560,-22771,-1,15948,1514,483,0,0,0,0,0,0,0,-6681,10418], [], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34449332, [15947802], [1090393,42193542,23316764,67736122,1,1,0,0,0,0,-6165,0,12896,38895,2382,-3244,386,1130,-158], [], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34622268, [15947798], [1090393,42193542,23316764,67736122,-2425842,-5324594,-29,535383,-152888,5833,-31895,0,65740,192446,11353,-16194,1805,1130,-158], [], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34418227, [15456523], [1056380,42193542,23316764,67736122,17,8,0,1,5,1,-61,0,122,372,23,-31,4,1130,-158], [], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34392339, [15045566], [1027959,42193542,23316764,67736122,29,2,0,3,9,2,-87003,0,173555,526676,32575,-44262,5335,1130,-158], [], 0⟩]
def part82 : List Node := [
  ⟨70171758, 33765849, [8707955], [592667,42193542,23316764,67736122,1134419,-141007,-1,205309,527526,87489,106258,0,-237190,-702577,-42137,58095,-6726,1130,-158], [], 0⟩]
def part83 : List Node := [
  ⟨71000000, 32538613, [0], [0,42193542,23316764,67734479,-5569632,2607416,14,919842,-290522,12129,428110,0,-852233,-2626163,-167218,228820,-28066,1130,-158], [], 0⟩]
def part84 : List Node := [
  ⟨71810308, 32636475, [0], [0,42193542,23316764,67712112,-4394761,-308781,-2,-1010649,1315483,-92524,50270,0,-112455,-322959,-18961,28039,-3053,1130,-158], [], 0⟩]
def part85 : List Node := [
  ⟨72958666, 32891681, [0], [0,42193542,23316764,67634042,-39252,554508,3,-48806,16666,7222,428111,0,-852235,-2626169,-167218,228821,-28066,1130,-158], [], 0⟩]
def part86 : List Node := [
  ⟨72958676, 33985785, [0], [0,42193542,23316764,67634041,0,17,-11737224,0,0,0,-1,9898899,-1,0,0,0,0,1130,-158], [], 0⟩]
def part87 : List Node := [
  ⟨72958677, 32905629, [0], [0,42193542,23316764,67634041,-1978621,-200088,-1,-835249,-1393133,267461,106258,0,-237191,-702578,-42137,58095,-6726,1130,-158], [], 0⟩]
def part88 : List Node := [
  ⟨73420422, 33013683, [0], [0,42193542,23316764,67586743,-319457,-99206,-1,-297055,-1371635,-329872,106259,0,-237192,-702581,-42137,58096,-6726,1130,-158], [], 0⟩]
def part89 : List Node := [
  ⟨75000000, 33389874, [0], [0,42193542,23316764,67352305,25,0,0,2,6,1,-617143,0,916065,2538439,122108,-145458,16485,1130,-158], [], 0⟩]
def part90 : List Node := [
  ⟨76000000, 33420202, [0], [0,42193542,23316764,67142675,26,1,0,2,7,1,-496786,0,624231,1608837,62702,-66730,7058,1130,-158], [], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33423207, [0], [0,42193542,23316764,67006782,28,1,0,3,8,1,-312193,0,383188,977217,37412,-39974,4217,1130,-158], [], 0⟩]
def part92 : List Node := [
  ⟨78000000, 33407102, [0], [0,42193542,23316764,66568596,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part93 : List Node := [
  ⟨78059353, 33405027, [0], [0,42193542,23316764,66548213,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32878304, [0], [0,42193542,23316764,65974686,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part95 : List Node := [
  ⟨80972418, 32193828, [0], [0,42193542,23316764,65284327,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part96 : List Node := [
  ⟨81010864, 32173732, [0], [0,42193542,23316764,65263949,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part97 : List Node := [
  ⟨81010874, 32173727, [0], [0,42193542,23316764,65263944,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part98 : List Node := [
  ⟨81010875, 32173726, [0], [0,42193542,23316764,65263943,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part99 : List Node := [
  ⟨82369314, 31400849, [0], [0,42193542,23316764,64475292,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part100 : List Node := [
  ⟨83000000, 30998894, [0], [0,42193542,23316764,64061297,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part101 : List Node := [
  ⟨83724007, 30501965, [0], [0,42193542,23316764,63545754,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part102 : List Node := [
  ⟨85000000, 29528827, [0], [0,42193542,23316764,62523852,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part103 : List Node := [
  ⟨85034730, 29500530, [0], [0,42193542,23316764,62493887,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part104 : List Node := [
  ⟨86299775, 28400671, [0], [0,42193542,23316764,61317852,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part105 : List Node := [
  ⟨87517491, 27207309, [0], [0,42193542,23316764,60015776,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25926168, [0], [0,42193542,23316764,58585723,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part107 : List Node := [
  ⟨89804653, 24563802, [0], [0,42193542,23316764,57025674,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part108 : List Node := [
  ⟨90871117, 23127607, [0], [0,42193542,23316764,55333480,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22944303, [0], [0,42193542,23316764,55113764,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21625846, [0], [0,42193542,23316764,53506827,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part111 : List Node := [
  ⟨92100723, 21286257, [0], [0,42193542,23316764,53085058,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part112 : List Node := [
  ⟨92100733, 21286242, [0], [0,42193542,23316764,53085038,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part113 : List Node := [
  ⟨92100734, 21286240, [0], [0,42193542,23316764,53085036,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part114 : List Node := [
  ⟨92842859, 20067671, [0], [0,42193542,23316764,51543171,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18463161, [0], [0,42193542,23316764,49439683,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16823351, [0], [0,42193542,23316764,47193143,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15977742, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part118 : List Node := [
  ⟨95378771, 15160294, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13487122, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11818144, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10168969, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8556689, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part123 : List Node := [
  ⟨98411147, 7000124, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5520214, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4140584, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2888471, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1796358, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part128 : List Node := [
  ⟨99869662, 905123, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271645, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part130 : List Node := [
  ⟨99978000, 192004, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120300, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77915, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41729, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22249, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11815, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6252, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1408, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part138 : List Node := [
  ⟨99999990, 160, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part139 : List Node := [
  ⟨99999999, 14, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
def part140 : List Node := [
  ⟨100000000, -4, [0], [0,42193542,23316764,45991795,0,0,0,0,0,0,0,0,0,0,0,0,0,1130,-158], [], 0⟩]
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
end Frankl.Grid.Finite00
#print axioms Frankl.Grid.Finite00.accepted
