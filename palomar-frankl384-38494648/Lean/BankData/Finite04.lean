module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Finite04
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -33197, [0], [0,0,0,4378420,0,0,-2575,1881,0,0,-3693,49,-19480,9017,-4190,0,-27,-3,1980], [], 0⟩]
def part01 : List Node := [
  ⟨1, -32808, [1], [0,11,3,4378420,0,7,-1363,1074,0,0,-78960,-727,-119480,58200,-27450,0,-85,-78,15959], [], 0⟩]
def part02 : List Node := [
  ⟨10, -4, [8], [2,94,27,4378420,0,60,6368,-4930,0,0,-1001827,193920,59690,-30868,14856,0,67,26,1724443], [], 0⟩]
def part03 : List Node := [
  ⟨100, -32640, [75], [15,852,246,4378414,0,547,-2818,2053,0,0,-11962,3083,-29480,13935,-6516,0,-33,-11,3378], [], 0⟩]
def part04 : List Node := [
  ⟨500, -31052, [375], [69,4008,1157,4378387,0,2576,-510,378,0,0,-1449,490,-19480,9017,-4190,0,-27,-3,1980], [], 0⟩]
def part05 : List Node := [
  ⟨1000, -29308, [750], [135,7791,2249,4378353,0,5007,565,-424,0,0,1035,-21,-19480,9017,-4190,0,-27,-3,1980], [], 0⟩]
def part06 : List Node := [
  ⟨2000, -26246, [1500], [262,15117,4364,4378286,0,9715,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part07 : List Node := [
  ⟨4000, -20776, [3000], [507,29274,8451,4378151,0,18814,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part08 : List Node := [
  ⟨8000, -11314, [6000], [979,56565,16330,4377881,0,36352,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part09 : List Node := [
  ⟨13000, -965, [9750], [1551,89590,25864,4377545,0,57577,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part10 : List Node := [
  ⟨22000, 61, [16500], [2548,147227,42504,4376938,0,94619,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part11 : List Node := [
  ⟨32595, 133, [24446], [3689,213144,61533,4376225,0,136981,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part12 : List Node := [
  ⟨130338, 1832, [97754], [13466,777949,224590,4369641,0,499965,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part13 : List Node := [
  ⟨293102, 8196, [219826], [28452,1643804,474557,4358677,0,1056423,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part14 : List Node := [
  ⟨520674, 23440, [390506], [48108,2779383,802392,4343348,0,1786226,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part15 : List Node := [
  ⟨812758, 52525, [609568], [72011,4160337,1201066,4323673,0,2673724,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100899, [876729], [99805,5766090,1664638,4299678,0,3705692,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174298, [1191640], [131174,7578426,2187849,4271395,0,4870426,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278571, [1553890], [165832,9580740,2765905,4238860,0,6157253,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419544, [1963006], [203511,11757598,3394352,4202115,0,7556254,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602892, [2418456], [243960,14094466,4068993,4161210,0,9058089,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part21 : List Node := [
  ⟨3892861, 785953, [2919646], [286938,16577493,4785828,4116196,0,10653856,850,-630,0,0,5314,-4,8983,-5033,2347,0,-6,22,-90079], [], 0⟩]
def part22 : List Node := [
  ⟨4621229, 1031031, [3465922], [332217,19193391,5541023,4067133,0,12335015,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1363564, [4056572], [379573,21929329,6330873,4014084,0,14093320,-318325,255192,0,0,6594,-23,-863292,722713,-382492,0,-345,-3930,-29898], [], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1723478, [4690826], [428791,24772866,7151786,3957120,0,15920775,-925964,844206,0,0,1035,-21,2893,750,7069,0,-3312788,-106253,-4895], [], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2155520, [5367856], [479662,27711876,8000262,3896313,0,17809589,-2056410,2513566,0,0,1034,-21,-812700,1338081,-834091,0,-794,-9565,-4897], [], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2866802, [6086781], [531981,30734530,8872885,3831744,0,19752158,-2719345,4471754,0,0,1033,-21,3432,-6007,8445,0,68108,-5169586,-4892], [], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3451383, [6846662], [585547,33829228,9766307,3763496,0,21741027,-1906633,5792050,0,0,1031,-21,498682,1623614,-773445,0,-646,-7854,-4888], [], 0⟩]
def part28 : List Node := [
  ⟨10000000, 4000568, [7500000], [630288,36414086,10512541,3704817,0,23402238,-53787,6272430,0,0,1034,-21,-656,-53825,-62816,0,-213,-143,-4893], [], 0⟩]
def part29 : List Node := [
  ⟨10195347, 4151323, [7646510], [640163,36984598,10677244,3691659,0,23768889,1829551,5866054,0,0,1034,-21,211161,-226488,-2133831,0,-3650,-7845,-4894], [], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4901951, [8485281], [695636,40189449,11602467,3616325,0,25828550,2722822,4630879,0,0,1034,-21,-75408,-1406452,-1795537,0,-6439,-4203,-4894], [], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5675527, [9361882], [751774,43432766,12538794,3537595,0,27912932,2142639,2742798,0,0,1035,-21,425659,188918,-60058,0,-34,-481,-4895], [], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6619833, [10275169], [808390,46703675,13483087,3455569,0,30015047,404746,470459,0,0,1035,-21,857222,957100,-371319,0,-271,-3329,-4895], [], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7584665, [11223952], [865297,49991447,14432248,3370355,0,32127999,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8605919, [12206995], [922313,42106535,15383212,3282064,0,34244964,565,-424,104702,-560820,1035,-21,2834,-1339,626,-346993,5,0,-4895], [], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9711665, [13223015], [979255,42106535,16332943,3190812,0,36359185,565,-424,-396230,-188843,1035,-21,2834,-1339,626,171450,5,0,-4895], [], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10871192, [14270687], [1035943,42106535,17278432,3096716,0,38463963,565,-424,53769,-299548,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part37 : List Node := [
  ⟨20464860, 12083912, [15348645], [1092197,42106535,18216692,2999901,0,40552648,565,-424,-53769,299548,1035,-21,2834,-1339,626,-171450,5,0,-4895], [], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13346523, [16455485], [1147840,42106535,19144754,2900492,0,42618631,565,-424,396230,188843,1035,-21,2834,-1339,626,346993,5,0,-4895], [], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14652635, [17589763], [1202694,42106535,20059661,2798618,0,44655328,565,-424,-104702,560820,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15995120, [18750000], [1256582,42106535,20958465,2694413,0,46656179,565,-424,0,0,1035,-21,-363415,-149876,46478,0,35,355,-4895], [], 0⟩]
def part41 : List Node := [
  ⟨26579578, 17366134, [19934684], [1309329,42106535,21838223,2588012,0,48614630,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18757144, [21142269], [1360757,42106535,22695987,2479554,0,50524120,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part43 : List Node := [
  ⟨29828242, 20158964, [22371181], [1410689,42106535,23528802,2369181,0,52378072,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part44 : List Node := [
  ⟨31493092, 21382167, [23619819], [1458947,42106535,20381704,2257036,0,54169870,-1551592,-1867840,0,0,1035,-21,90270,1393253,1719045,0,6009,3922,-4895], [], 0⟩]
def part45 : List Node := [
  ⟨33182072, 22907372, [24886554], [1505352,42106535,20381704,2143266,0,55892846,-2669047,-3944559,0,0,1035,-21,-694274,-1567787,698906,0,570,6801,-4895], [], 0⟩]
def part46 : List Node := [
  ⟨34892979, 24328353, [26169734], [1549721,42106535,20381704,2028018,0,57540251,-2342473,-5465994,0,0,1035,-21,-711003,-698478,261317,0,194,2276,-4895], [], 0⟩]
def part47 : List Node := [
  ⟨36623583, 25669718, [27467687], [1591870,42106535,20381704,1911444,0,59105234,-748340,-6216148,0,0,1034,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part48 : List Node := [
  ⟨38371627, 26967416, [28778720], [1631612,42106535,20381704,1793696,0,60580807,1250791,-6089597,0,0,1031,-21,2837,-1341,627,0,5,0,-4877], [], 0⟩]
def part49 : List Node := [
  ⟨40000000, 28116753, [30000000], [1666018,42106535,20381704,1684008,0,61858298,2567326,-5088903,0,0,1032,-21,2785,-3300,-5652,0,3312799,106253,-4881], [], 0⟩]
def part50 : List Node := [
  ⟨40134833, 28057881, [30101125], [1668752,42106535,20381704,1674925,0,61959810,2491552,-3358038,0,0,1029,-21,-223325,328612,2167045,0,3862,7588,-4866], [], 0⟩]
def part51 : List Node := [
  ⟨41910900, 29074969, [31433175], [1703093,42106535,20381704,1555289,0,63234861,1063195,-1145252,0,0,1031,-21,528932,-1382642,935949,0,941,11275,-4876], [], 0⟩]
def part52 : List Node := [
  ⟨43697514, 30256827, [32773136], [1734428,42106535,20381704,1434942,0,64398305,565,-424,0,0,1034,-21,2114,3635,-7396,0,-68098,5169584,-4895], [], 0⟩]
def part53 : List Node := [
  ⟨45492346, 31213550, [34119260], [1762541,42106535,20381704,1314042,0,65442141,730569,-617549,0,0,994,-21,1026653,-972468,534722,0,493,5644,-4459], [], 0⟩]
def part54 : List Node := [
  ⟨47293055, 31926673, [35469791], [1787206,42106535,20381704,1192745,0,66357939,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part55 : List Node := [
  ⟨49097293, 32575296, [36822970], [1808181,42106535,20381704,1071211,0,67136733,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part56 : List Node := [
  ⟨50902707, 33143617, [38177030], [1825207,42106535,20381704,949598,0,67768888,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part57 : List Node := [
  ⟨52706945, 33629182, [39530209], [1838001,42106535,20381704,828064,0,68243923,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part58 : List Node := [
  ⟨54507654, 34030324, [40880740], [1846252,42106535,20381704,706768,0,68550295,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part59 : List Node := [
  ⟨55000000, 34125359, [41250000], [1847675,42106535,20381704,673603,0,68603122,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part60 : List Node := [
  ⟨56302486, 34345406, [42226864], [1849614,42106535,20381704,585867,0,68675098,-4077,2933,0,0,10362,-24,-26320,11822,-5365,0,-33,-9,-87052], [], 0⟩]
def part61 : List Node := [
  ⟨58089100, 34657355, [40318241], [1747369,42106535,20381704,465520,0,68677280,13539,-10656,0,0,573578,3038,49704,-30182,15064,0,72,87,-3606913], [], 0⟩]
def part62 : List Node := [
  ⟨59865167, 34657355, [37630651], [1619761,42106535,20381704,345884,0,68677280,1775,-1348,0,0,915163,328214,16648,-7717,3606,0,37,-10,-915831], [], 0⟩]
def part63 : List Node := [
  ⟨60000000, 34657355, [37415292], [1609660,42106535,20381704,336802,0,68677280,3473,-2677,0,0,231718,60758,13655,-6443,3010,0,34,-4,-1277040], [], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34657355, [34780093], [1487412,42106535,20381704,231383,0,68677280,3495,-2691,0,0,263862,-26852,17045,-8505,4049,0,36,-1,-696630], [], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34657337, [34667676], [1482249,42106535,20381704,227114,0,68677280,3548,-2733,0,0,195122,-20854,17162,-8577,4085,0,36,-1,-642053], [], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34657355, [33998590], [1451605,42106535,20381704,202081,0,68677280,3547,-2732,0,0,211392,-24659,17139,-8561,4077,0,36,-1,-680195], [], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34657355, [32421992], [1379936,42106535,20381704,145577,0,68677280,3648,-2811,0,0,157598,-19048,14688,-7283,3460,0,34,-2,-793993], [], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34644912, [32421972], [1379935,42106535,20381704,145576,0,68677280,565,-424,0,0,1035,-21,-65590,30129,-13974,0,-56,-26,-48187], [], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34657355, [32421970], [1379935,42106535,20381704,145576,0,68677280,3528,-2717,0,0,209393,-14172,17020,-8489,4041,0,36,-1,-674443], [], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34657355, [31358155], [1331979,42106535,20381704,109365,0,68677280,3551,-2735,0,0,207873,-26073,17167,-8578,4086,0,36,-1,-672272], [], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34657355, [30064998], [1274092,42106535,20381704,67360,0,68677280,3583,-2760,0,0,187363,-41131,16910,-8465,4034,0,35,-1,-652792], [], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34657355, [27585864], [1164257,42106535,20381704,0,0,68677280,3597,-2766,0,0,276350,-387912,21376,-11058,5320,0,38,3,-279514], [], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34635933, [23135873], [970353,42106535,20381704,0,0,68677280,-747,601,0,0,-15408,-877,-10189,4106,-1834,0,-23,-17,26951], [], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34631185, [22603188], [947385,42106535,20381704,0,0,68677280,-732,515,0,0,-15409,-877,-10188,4099,-1819,0,-23,4,26952], [], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34614556, [21063098], [881235,42106535,20381704,0,0,68677280,-732,515,0,0,-15409,-877,-10188,4099,-1819,0,-23,4,26952], [], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34548399, [17513071], [730055,42106535,20381704,0,1793411,68677280,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34495071, [15947846], [663898,42106535,20381704,0,1793411,68677280,-732,515,0,0,-15409,-877,-13791,5457,-2431,0,-26,9,17909], [], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34495069, [15947802], [663897,42106535,20381704,0,1793411,68677280,-732,515,0,0,-15409,-877,-13791,5457,-2431,0,-26,9,17909], [], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34495069, [15947798], [663896,42106535,20381704,0,1793411,68677280,-732,515,0,0,-15409,-877,-13791,5457,-2431,0,-26,9,17909], [], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34502606, [15456523], [643187,42106535,20381704,0,1793411,68677280,15286,-11786,0,0,-256622,-8636,19778,-25148,13645,0,3,246,650422], [], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34600318, [15045566], [625883,42106535,20381704,0,1793411,68677280,4896,-3724,0,0,-517534,1372,27060,-13689,6466,0,44,9,3276923], [], 0⟩]
def part82 : List Node := [
  ⟨70171758, 34642703, [14034352], [576242,42106535,20381704,0,1793411,68662761,-1218,901,0,0,-904222,-24189,-2275,2126,-1050,0,17,-22,3397858], [], 0⟩]
def part83 : List Node := [
  ⟨71000000, 34598457, [14200000], [575874,42106535,20381704,0,1793411,68618899,3778,-2956,0,0,-285595,6606,25899,-13824,6733,0,44,16,986164], [], 0⟩]
def part84 : List Node := [
  ⟨71810308, 34525477, [14362062], [575266,42106535,20381704,0,1793411,68546491,3235,-2530,0,0,-237919,2449,19020,-10389,5077,0,39,15,988162], [], 0⟩]
def part85 : List Node := [
  ⟨72958666, 34369629, [14591733], [573967,42106535,20381704,0,1793411,68391606,3163,-2471,0,0,-167167,1404,18604,-10143,4954,0,38,14,728966], [], 0⟩]
def part86 : List Node := [
  ⟨72958676, 34369627, [14591735], [573967,42106535,20381704,0,1793411,68391604,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part87 : List Node := [
  ⟨72958677, 34369627, [14591735], [573967,42106535,20381704,0,1793411,68391604,2828,-2201,0,0,-63123,409,16658,-9005,4386,0,34,12,297164], [], 0⟩]
def part88 : List Node := [
  ⟨73420422, 34288994, [14684084], [573293,42106535,20381704,0,1793411,68311332,1417,-1084,0,0,-6139,22,8183,-4220,2026,0,16,4,30409], [], 0⟩]
def part89 : List Node := [
  ⟨75000000, 33931334, [15000000], [570295,42106535,20381704,0,1793411,67954128,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part90 : List Node := [
  ⟨76000000, 33636255, [15200000], [567810,42106535,20381704,0,1793411,67658007,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33451186, [15309397], [566246,42106535,20381704,0,1793411,67471620,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part92 : List Node := [
  ⟨78000000, 32874169, [15600000], [561341,42106535,20381704,0,1793411,66887162,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part93 : List Node := [
  ⟨78059353, 32847868, [15611871], [561116,42106535,20381704,0,1793411,66860401,565,-424,0,0,1035,-21,2833,-1339,626,0,5,0,-4896], [], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32121343, [15907028], [554876,42106535,20381704,0,1793411,66116861,564,-424,0,0,1037,-21,2828,-1336,625,0,5,0,-4902], [], 0⟩]
def part95 : List Node := [
  ⟨80972418, 31272231, [16194484], [547493,42106535,20381704,0,1793411,65237126,552,-376,0,0,1036,-21,2831,-1334,617,0,3,-8,-4899], [], 0⟩]
def part96 : List Node := [
  ⟨81010864, 31247493, [16202173], [547276,42106535,20381704,0,1793411,65211317,534,-304,0,0,1035,-21,2834,-1330,605,0,-1,-21,-4895], [], 0⟩]
def part97 : List Node := [
  ⟨81010874, 31247486, [16202175], [547276,42106535,20381704,0,1793411,65211310,564,-423,0,0,1039,-21,2824,-1335,624,0,5,0,-4905], [], 0⟩]
def part98 : List Node := [
  ⟨81010875, 31247486, [16202175], [547276,42106535,20381704,0,1793411,65211310,407,190,0,0,1036,-21,2829,-1291,516,0,-28,-107,-4898], [], 0⟩]
def part99 : List Node := [
  ⟨82369314, 30301818, [16473863], [538931,42106535,20381704,0,1793411,64216958,307,575,0,0,1037,-21,2826,-1261,447,0,-49,-174,-4901], [], 0⟩]
def part100 : List Node := [
  ⟨83000000, 29813466, [16600000], [534571,42106535,20381704,0,1793411,63697388,-286,1780,0,0,1036,-21,2966,-1002,104,0,-33,-123,-4897], [], 0⟩]
def part101 : List Node := [
  ⟨83724007, 29288353, [16275993], [515420,42106535,20381704,0,1793411,63133935,307,578,0,0,1035,-21,2831,-1263,448,0,-49,-175,-4895], [], 0⟩]
def part102 : List Node := [
  ⟨85000000, 28388087, [15000000], [461750,42106535,20381704,0,1793411,62156056,377,306,0,0,1035,-21,2832,-1284,496,0,-34,-127,-4895], [], 0⟩]
def part103 : List Node := [
  ⟨85034730, 28361979, [14965270], [460309,42106535,20381704,0,1793411,62127467,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part104 : List Node := [
  ⟨86299775, 27348553, [13700225], [408596,42106535,20381704,0,1793411,61007407,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part105 : List Node := [
  ⟨87517491, 26249348, [12482509], [360289,42106535,20381704,0,1793411,59768816,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25066775, [11313708], [315380,42106535,20381704,0,1793411,58406963,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part107 : List Node := [
  ⟨89804653, 23804423, [10195347], [273850,42106535,20381704,0,1793411,56917291,565,-424,0,0,1035,-21,2833,-1339,626,0,5,0,-4896], [], 0⟩]
def part108 : List Node := [
  ⟨90871117, 22467091, [9128883], [235666,42106535,20381704,0,1793411,55295377,565,-424,0,0,1035,-21,2833,-1339,626,0,5,0,-4896], [], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22295884, [9000000], [231150,42106535,20381704,0,1793411,55084288,565,-424,0,0,1036,-21,2832,-1338,626,0,5,0,-4897], [], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21060823, [8115708], [200782,42106535,20381704,0,1793411,53536881,565,-424,0,0,1035,-21,2833,-1339,626,0,5,0,-4896], [], 0⟩]
def part111 : List Node := [
  ⟨92100723, 20741676, [7899277], [193517,42106535,20381704,0,1793411,53129696,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part112 : List Node := [
  ⟨92100733, 20741662, [7899267], [193517,42106535,20381704,0,1793411,53129676,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part113 : List Node := [
  ⟨92100734, 20741660, [7899266], [193517,42106535,20381704,0,1793411,53129675,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part114 : List Node := [
  ⟨92842859, 19592924, [7157141], [169139,42106535,20381704,0,1793411,51637479,565,-424,0,0,1035,-21,2833,-1339,626,0,5,0,-4896], [], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18072007, [6254434], [140664,42106535,20381704,0,1793411,49592796,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16508004, [5408762], [115274,42106535,20381704,0,1793411,47398292,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15697788, [5000000], [103486,42106535,20381704,0,1793411,46220501,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part118 : List Node := [
  ⟨95378771, 14912225, [4621229], [92867,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13297394, [3892861], [73333,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11677733, [3224608], [56543,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10069054, [2617341], [42357,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8488918, [2071853], [30618,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part123 : List Node := [
  ⟨98411147, 6956841, [1588853], [21153,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5494652, [1168972], [13773,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4127012, [812758], [8270,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2882292, [520674], [4414,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1794152, [293102], [1956,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part128 : List Node := [
  ⟨99869662, 904618, [130338], [617,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271606, [32595], [84,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part130 : List Node := [
  ⟨99978000, 191985, [22000], [48,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120293, [13000], [22,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77912, [8000], [11,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41728, [4000], [4,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22248, [2000], [1,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11815, [1000], [1,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6252, [500], [0,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1408, [100], [0,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part138 : List Node := [
  ⟨99999990, 160, [10], [0,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part139 : List Node := [
  ⟨99999999, 14, [1], [0,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
def part140 : List Node := [
  ⟨100000000, -4, [0], [0,42106535,20381704,0,1793411,46630827,565,-424,0,0,1035,-21,2834,-1339,626,0,5,0,-4895], [], 0⟩]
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
end Frankl.Grid.Finite04
#print axioms Frankl.Grid.Finite04.accepted
