module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Finite08
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -4, [0], [0,0,0,2517028,1830896,0,-3035,-187,-2,-5,-29,-20,5163,-30278,-6818,0,0,0,3,0,514,-731,224580,50744], [], 0⟩]
def part01 : List Node := [
  ⟨1, -612, [1], [0,11,3,2517028,1830896,7,-330,59,0,1,4,66,-505,2534,31,0,0,0,-14,3,-1084,10937,438,1745], [], 0⟩]
def part02 : List Node := [
  ⟨10, -558, [8], [2,94,25,2517028,1830896,61,-330,59,0,1,4,66,-505,2534,31,0,0,0,-14,3,-1084,10932,438,1745], [], 0⟩]
def part03 : List Node := [
  ⟨100, -157, [75], [16,855,229,2517024,1830894,551,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part04 : List Node := [
  ⟨500, -4, [375], [76,4024,1080,2517009,1830883,2591,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part05 : List Node := [
  ⟨1000, -4, [750], [148,7821,2099,2516989,1830870,5036,-330,58,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part06 : List Node := [
  ⟨2000, -4, [1500], [287,15174,4072,2516951,1830843,9772,-333,58,1,0,15,77,-508,2535,31,0,-2,-6,-9,-1,274,-2686,-123,-137], [], 0⟩]
def part07 : List Node := [
  ⟨4000, -2, [3000], [555,29385,7886,2516873,1830789,18924,-364,66,6,15,89,127,-526,2538,31,0,0,-25,-44,0,280,-2683,-123,-136], [], 0⟩]
def part08 : List Node := [
  ⟨8000, 5, [6000], [1072,56779,15237,2516718,1830681,36566,-331,65,1,0,10,71,-507,2534,31,0,0,-3,-3,1,274,-2686,-123,-137], [], 0⟩]
def part09 : List Node := [
  ⟨13000, 20, [9750], [1698,89930,24133,2516525,1830546,57916,-330,60,0,0,5,66,-505,2534,31,0,0,0,3,0,274,-2686,-123,-137], [], 0⟩]
def part10 : List Node := [
  ⟨22000, 61, [16500], [2791,147786,39658,2516176,1830304,95175,-326,58,1,1,7,65,-505,2534,31,0,0,0,3,-1,273,-2686,-123,-137], [], 0⟩]
def part11 : List Node := [
  ⟨32595, 133, [24446], [4040,213953,57414,2515766,1830019,137787,-316,51,0,0,4,63,-504,2534,31,0,0,0,3,-3,273,-2686,-123,-137], [], 0⟩]
def part12 : List Node := [
  ⟨130338, 1832, [97754], [14746,780901,209553,2511981,1827387,502906,-329,60,0,0,1,65,-505,2534,31,0,0,0,3,-1,274,-2687,-123,-137], [], 0⟩]
def part13 : List Node := [
  ⟨293102, 8196, [219826], [31157,1650041,442785,2505678,1823005,1062639,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part14 : List Node := [
  ⟨520674, 23440, [390506], [52681,2789928,748672,2496866,1816877,1796735,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part15 : List Node := [
  ⟨812758, 52525, [609568], [78856,4176121,1120654,2485555,1809013,2689455,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100899, [876729], [109292,5787965,1553189,2471761,1799422,3727495,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174298, [1191640], [143644,7607177,2041371,2455502,1788117,4899082,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278571, [1553890], [181596,9617088,2580726,2436799,1775112,6193480,-338,59,-4,1,-48,58,-525,2537,31,0,0,-1,54,-1,278,-2691,-122,-137], [], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419544, [1963006], [222857,11802204,3167098,2415675,1760425,7600712,-345,58,-9,2,-97,51,-544,2539,31,0,0,-3,102,-1,281,-2696,-122,-137], [], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602892, [2418456], [267150,14147938,3796571,2392160,1744074,9111383,-349,55,-24,-102,-396,51,-547,2540,31,0,0,-3,114,-1,298,-2728,-122,-137], [], 0⟩]
def part21 : List Node := [
  ⟨3892861, 834028, [2919646], [314214,16640385,4465414,2366283,1726081,10716538,-347,58,-10,2,-113,49,-550,2540,31,0,1,10,-178,0,-79938,40759,-122,-137], [], 0⟩]
def part22 : List Node := [
  ⟨4621229, 1111998, [3465922], [363797,19266207,5170049,2338078,1706470,12407589,-147,2623,1700304,-1203872,941987,3146,-1906,2965,31,-1,10,224,-4119,16,-746628,493240,-123,-137], [], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1459468, [4056572], [415654,22012526,5907018,2307582,1685266,14176239,-760,3215,-737689,-2171675,3827091,4399,-1297,2696,31,-1,10,279,-4504,18,-817442,651568,-124,-137], [], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1847862, [4690826], [469552,24866850,6672970,2274834,1662496,16014446,-12727,60882,239880,1854959,5091439,-11931,-22859,186,31,0,0,-110,1551,-6,-255824,168666,-123,-137], [], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2212360, [5367856], [525258,27817010,7464640,2239878,1638191,17914373,253050,-2738817,607,3945,12061,75041,637382,1701002,31,-582,6431,-292317,-1664488,8530,141,-2780,-123,-137], [], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2803476, [6086781], [582551,30851132,8278840,2202759,1612381,19868371,1312,-4691846,517,3350,10216,41383,205973,221052,31,1,-11,-716,11097,-43,-155443,141383,-123,-137], [], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3473192, [6846662], [641208,33957570,9112447,2163526,1585102,21868941,-251204,-5871196,425,2751,8366,22798,66327,30648,31,0,-7,-397,7058,-34,11387,-20470,-123,-137], [], 0⟩]
def part28 : List Node := [
  ⟨10000000, 4024237, [7500000], [690202,36552236,9808720,2129793,1561647,23539926,-425274,-6082418,332,2147,6512,12483,21120,6151,31,0,0,0,3,-5,274,-2686,-123,-137], [], 0⟩]
def part29 : List Node := [
  ⟨10195347, 4096646, [7646510], [701016,37124912,9962397,2122228,1556387,23908734,-466413,-5290687,238,1540,4655,6682,6471,3001,31,0,0,0,0,-73,274,-2687,-123,-137], [], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4753979, [8485281], [761762,40341922,10825675,2078922,1526275,25980514,-361751,-3626546,143,929,2796,3287,1681,2607,31,1,13,216,-20672,-448758,314,-2698,-122,-137], [], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5555124, [9361882], [823236,43597543,11699314,2033662,1494806,28077159,-143760,-1361780,49,324,963,1071,0,2566,31,2,36,860,-54485,-1060519,384,-2719,-122,-137], [], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6619833, [10275169], [885234,46880861,12580386,1986507,1462019,30191642,-333,63,0,-1,-1,63,-510,2536,31,11,140,3227,-131830,-2028773,337,-2707,-122,-137], [], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7584665, [11223952], [947551,50181106,13466000,1937520,1427957,32317026,-325,54,0,1,3,69,-504,2532,31,0,0,0,4,-1,273,-2684,-122,-137], [], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8602072, [12206995], [1009987,42266281,14353297,1886765,1392666,34446446,-315,47,1,8,22,73,-499,2511,31,138801,-797624,28620,-85866,75,155,-2655,-122,-137], [], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9709628, [13223015], [1072342,42266281,15239443,1834306,1356191,36573106,-319,51,1,6,17,71,-501,2525,31,-335739,-329781,7700,-21154,-112,246,-2679,-123,-137], [], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10870171, [14270687], [1134418,42266281,16121631,1780213,1318580,38690268,-329,58,0,1,6,66,-505,2533,31,0,1,-4,-1,-43,273,-2686,-123,-137], [], 0⟩]
def part37 : List Node := [
  ⟨20464860, 12083912, [15348645], [1196019,42266281,16997074,1724557,1279881,40791242,-338,66,0,-4,-6,61,-508,2540,31,0,-1,4,7,42,274,-2686,-123,-137], [], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13346001, [16455485], [1256951,42266281,17863002,1667409,1240146,42869380,-344,70,0,-6,-13,58,-510,2550,31,335739,329781,-7700,21159,111,301,-2692,-123,-137], [], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14652635, [17589763], [1317020,42266281,18716655,1608845,1199425,44918060,-332,60,0,0,2,65,-506,2537,31,-138801,797624,-28620,85868,-77,390,-2712,-123,-137], [], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15993967, [18750000], [1376031,42266281,19555284,1548940,1157773,46930683,119749,1133440,-40,-267,-788,-755,-902,2512,31,-2,11,0,4,-1,274,-2686,-123,-137], [], 0⟩]
def part41 : List Node := [
  ⟨26579578, 17366134, [19934684], [1433792,42266281,20376141,1487774,1115243,48900657,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18757144, [21142269], [1490108,42266281,21176477,1425424,1071890,50821382,-330,59,0,1,4,66,-505,2534,31,0,0,0,9,130,274,-2686,-123,-137], [], 0⟩]
def part43 : List Node := [
  ⟨29828242, 20157916, [22371181], [1544787,42266281,21953535,1361974,1027773,52686241,-330,59,0,1,4,66,-505,2534,31,0,0,0,6,63,274,-2686,-122,-137], [], 0⟩]
def part44 : List Node := [
  ⟨31493092, 21416562, [23619819], [1597632,42266281,19017137,1297505,982947,54488581,345072,3436092,-133,-871,-2614,-2900,-2419,2478,31,-1,-13,-216,20693,449013,234,-2677,-123,-137], [], 0⟩]
def part45 : List Node := [
  ⟨33182072, 22928909, [24886554], [1648448,42266281,19017137,1232102,937471,56221694,462072,5169514,-228,-1481,-4470,-6133,-6663,2184,31,-11,-140,-3227,131829,2028594,212,-2670,-123,-137], [], 0⟩]
def part46 : List Node := [
  ⟨34892979, 24328353, [26169734], [1697035,42266281,19017137,1165850,891405,57878792,434407,6050370,-322,-2088,-6328,-11620,-19612,-169,31,-2,-36,-861,54514,1060750,166,-2660,-123,-137], [], 0⟩]
def part47 : List Node := [
  ⟨36623583, 25544161, [27467687], [1743191,42266281,19017137,1098834,844808,59452983,270746,5933575,-416,-2693,-8182,-21355,-59560,-18470,31,0,6,463,-7100,26,193286,-128256,-123,-137], [], 0⟩]
def part48 : List Node := [
  ⟨38371627, 26967416, [28778720], [1786710,42266281,19017137,1031144,797742,60937238,22298,4838388,-508,-3293,-10032,-38879,-182957,-160725,31,6,-107,-7515,120756,-575,-5322568,3251806,-125,-137], [], 0⟩]
def part49 : List Node := [
  ⟨40000000, 27759186, [30000000], [1824387,42266281,19017137,968088,753899,62222245,-232998,2945381,-598,-3887,-11877,-70609,-564167,-1266422,31,-2,42,2234,-41890,220,-395861,1505951,-123,-137], [], 0⟩]
def part50 : List Node := [
  ⟨40134833, 28209110, [30101125], [1827381,42266281,19017137,962867,750268,62324354,-414948,566673,-687,-4476,-13717,-128129,-1741866,-9860648,31,0,1,31,-546,2,-580,-1460,-122,-137], [], 0⟩]
def part51 : List Node := [
  ⟨41910900, 29181935, [31433175], [1864986,42266281,19017137,894091,702448,63606907,95147,-454680,116,592,1996,24151,-783297,-7743665,31,-2,36,2043,-36313,169,-57827,103039,-123,-137], [], 0⟩]
def part52 : List Node := [
  ⟨43697514, 29966833, [32773136], [1899300,42266281,19017137,824907,654343,64777196,812883,-1410640,1098,6658,21036,266395,519534,-3851989,31,-5,86,4829,-86789,412,-235939,440331,-123,-137], [], 0⟩]
def part53 : List Node := [
  ⟨45492346, 31469093, [34119260], [1930085,42266281,19017137,755405,606017,65827173,1088919,-1125631,1128,7029,21661,705142,1220927,-423819,31,0,8,781,-11419,49,1879414,11132124,-127,-137], [], 0⟩]
def part54 : List Node := [
  ⟨47293055, 32002602, [35469791], [1957095,42266281,19017137,685675,557533,66748359,1208774,-1663736,1419,8483,26976,489823,1033585,-1568209,31,-505,8489,483172,-8528997,36518,-72688,18488,-123,-137], [], 0⟩]
def part55 : List Node := [
  ⟨49097293, 32690647, [36822970], [1980064,42266281,19017137,615809,508954,67531736,777491,-474472,786,5327,15429,1008934,2092564,-327137,31,0,-8,-661,9269,-40,-402581,6074770,-125,-137], [], 0⟩]
def part56 : List Node := [
  ⟨50902707, 33231255, [38177030], [1998708,42266281,19017137,545897,460344,68167610,192469,392724,201,2442,4482,1411556,4072861,-620711,31,0,4,94,-5956,52,-322274,907936,-123,-137], [], 0⟩]
def part57 : List Node := [
  ⟨52706945, 34074497, [39530209], [2012718,42266281,19017137,476030,411765,68645440,-356999,1048455,-310,-81,-5613,1709980,7088792,-1549168,31,-111,2023,3299065,-301379,271,326,-2686,-123,-137], [], 0⟩]
def part58 : List Node := [
  ⟨54507654, 34363774, [40880740], [2021754,42266281,19017137,406300,363281,68953615,-1675533,58159,383,-2063,2429,-3779935,4348230,-953934,31,-234,3935,2488787,2263215,-3780,-1548,-2062,-122,-137], [], 0⟩]
def part59 : List Node := [
  ⟨55000000, 34346836, [41250000], [2023312,42266281,19017137,387235,350024,69006753,816947,-195531,204,-1797,1099,-2416874,1759250,-346011,31,-111,2023,3301052,-302744,273,411,-2693,-122,-137], [], 0⟩]
def part60 : List Node := [
  ⟨56302486, 34462252, [42226864], [2025435,42266281,19017137,336798,314955,69079152,2153869,-235678,27,-1432,-431,-1384757,619978,-63571,31,0,6,35,-2445,10,-484000,209364,-122,-137], [], 0⟩]
def part61 : List Node := [
  ⟨58089100, 34612908, [40318241], [1913471,42266281,19017137,267614,266850,69081346,2811675,-225290,-155,-1046,-2015,-757643,203956,-6203,31,0,2,-27,-911,4,-210391,131003,-126,-75], [], 0⟩]
def part62 : List Node := [
  ⟨59865167, 34653629, [37630651], [1773733,42266281,19017137,198839,219030,69081346,2618440,-178692,-335,-659,-3598,-397010,67333,611,31,0,0,0,-14,3,-1706,10665,-154,556], [], 0⟩]
def part63 : List Node := [
  ⟨60000000, 34634777, [37415292], [1762672,42266281,19017137,193618,215400,69081346,1632255,-102705,-369,-305,-3784,-175729,21942,-461,31,0,0,0,-15,2,-1712,10682,-154,556], [], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34646224, [34780093], [1628803,42266281,19017137,133015,173262,69081346,152042,-9619,-41,-27,-393,-15570,3750,-9142,-131,0,0,0,-15,2,-1712,10682,-154,556], [], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34646666, [34667676], [1623150,42266281,19017137,130561,171556,69081346,1476,-265,-2,-2,-20,-288,2163,-10097,-149,0,0,0,-15,3,-1723,10689,-154,556], [], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34656647, [33998590], [1589592,42266281,19017137,116171,161550,69081346,-3868,485,3,4,33,602,-3327,17840,-406826,0,0,0,21,-5,2133,-20353,-20023,574870], [], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34657355, [32421992], [1511111,42266281,19017137,83688,138964,69081346,-562,269,2,3,22,258,-3164,17298,-433786,0,0,0,20,-4,1988,-19275,-12396,200944], [], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34654740, [32421972], [1511110,42266281,19017137,83688,138964,69081346,1513,-260,-1,-2,-19,-289,2120,-9897,-216,0,0,0,-14,3,-1084,10932,438,1745], [], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34657355, [32421970], [1511110,42266281,19017137,83688,138964,69081346,-2048,606,4,7,50,620,-6526,36256,-71159,0,0,0,19,-4,1532,-19070,-32374,492263], [], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34657355, [31358155], [1458595,42266281,19017137,62871,124490,69081346,-2155,376,2,4,28,426,-3289,17833,19618,0,0,1,23,-5,2118,-22506,-56315,119421], [], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34657355, [30064998], [1395205,42266281,19017137,38724,107700,69081346,-2074,426,2,4,33,465,-4035,22076,44392,0,0,0,20,-4,1764,-18943,-15350,-116730], [], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34657355, [27585864], [1274930,42266281,19017137,0,77893,69081346,-2087,416,2,4,32,457,-3888,21237,49813,0,0,0,21,-5,1901,-20980,-42179,-144143], [], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34657355, [23135873], [1062593,42266281,19017137,0,31827,69081346,-2147,376,2,4,28,425,-3285,17796,116036,0,0,0,20,-4,1664,-19548,-27416,-554957], [], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34657355, [22603188], [1037442,42266281,19017137,0,26925,69081346,-2153,386,2,4,29,434,-3422,18583,600429,0,0,0,20,-4,1879,-18884,-6033,-408566], [], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34644880, [21063098], [965004,42266281,19017137,0,13462,69081346,-2109,376,2,4,28,424,-3329,18050,84791,0,0,1,21,-4,2322,-19249,1409,-204456], [], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34588916, [17513071], [799453,42266281,19017137,0,0,69081346,-1507363,94364,368,274,3794,157688,-20312,6437,31,0,-4,81,1379,-7,344852,-144177,-122,-137], [], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34647437, [15947846], [727008,42266281,19017137,0,0,69081346,-2556523,172568,351,623,3762,369628,-60463,4499,31,234,-3935,-2488825,-2263271,3779,2139,-3459,-123,-137], [], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34657355, [15947802], [727006,42266281,19017137,0,0,69081346,-2831612,222396,174,1009,2180,711200,-180859,9104,31,111,-2023,-3301022,302777,-275,141,-2681,-123,-137], [], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34657355, [15947798], [727005,42266281,19017137,0,0,69081346,-2249819,236453,-8,1395,596,1302873,-547700,51772,31,111,-2023,-3299065,301386,-273,222,-2687,-123,-137], [], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34582553, [15456523], [704328,42266281,19017137,0,0,69081346,-987276,212773,-190,1778,-992,2352733,-1662540,375582,31,1,-9,-160,3610,-16,659638,-395870,-104,-136], [], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34657355, [15045566], [685378,42266281,19017137,0,0,69081346,1652198,-57627,-382,2064,-2421,3838670,-4605781,1176796,31,0,-1,-27,585,-3,116129,-225892,-64,-135], [], 0⟩]
def part82 : List Node := [
  ⟨70171758, 34291266, [8707955], [395153,42266281,19017137,0,0,69081346,311308,-1071273,332,21,5870,-1908685,-7597727,1930156,31,1,-13,-371,5779,-24,1025828,-1057340,-18,-133], [], 0⟩]
def part83 : List Node := [
  ⟨71000000, 34299547, [0], [0,42266281,19017137,0,0,69079671,424991,-334131,696,4533,13899,136045,1970169,13204176,31,0,-8,-781,11426,-50,-1924301,-13789225,119,-129], [], 0⟩]
def part84 : List Node := [
  ⟨71810308, 33062492, [0], [0,42266281,19017137,0,0,69056860,-602004,1219035,-907,-5596,-17506,-181102,-286754,5906638,31,-6,107,7515,-120756,574,5451812,-4032229,-16,-133], [], 0⟩]
def part85 : List Node := [
  ⟨72958666, 33060557, [0], [0,42266281,19017137,0,0,68977239,-1211372,1771147,-1487,-8819,-28206,-452436,-1090416,2345552,31,1,-18,-840,17742,-101,512080,-3090600,-65,-135], [], 0⟩]
def part86 : List Node := [
  ⟨72958676, 32921296, [0], [0,42266281,19017137,0,0,68977238,-1132852,1260159,-1195,-7368,-22892,-644818,-1112651,567119,31,4,-62,-3431,62629,-323,314944,-823675,-123,-137], [], 0⟩]
def part87 : List Node := [
  ⟨72958677, 32907879, [0], [0,42266281,19017137,0,0,68977238,-883988,649270,-902,-5910,-17573,-949908,-1890509,390614,31,4,-64,-3608,64834,-307,180303,-318855,-106,-136], [], 0⟩]
def part88 : List Node := [
  ⟨73420422, 33454134, [0], [0,42266281,19017137,0,0,68929001,-318344,-216233,-336,-3067,-7108,-1312222,-3477784,471594,31,505,-8489,-483175,8529473,-36522,75000,-28903,-121,-136], [], 0⟩]
def part89 : List Node := [
  ⟨75000000, 33540685, [0], [0,42266281,19017137,0,0,68689907,11900,-60334,-239892,-1855020,-5091374,12248,23169,5417,31,0,-1,104,2831,-41,282366,-608842,-123,-137], [], 0⟩]
def part90 : List Node := [
  ⟨76000000, 33658040, [0], [0,42266281,19017137,0,0,68476114,94,-3075,737741,2171588,-3827178,-4336,333,2336,31,582,-6431,292324,1664613,-8532,406,-2561,-123,-137], [], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33584336, [0], [0,42266281,19017137,0,0,68337522,-519,-2488,-1700348,1203986,-942172,-3072,954,2009,31,0,-4,-65,1588,-8,404689,-249521,-123,-137], [], 0⟩]
def part92 : List Node := [
  ⟨78000000, 33472916, [0], [0,42266281,19017137,0,0,67890634,-331,62,3,-2,9,57,-499,2530,31,0,0,1,17,-1,273,-2683,-123,-137], [], 0⟩]
def part93 : List Node := [
  ⟨78059353, 33452421, [0], [0,42266281,19017137,0,0,67869846,-307,10,-1,6,6,76,-482,2322,31,0,0,1,-5,-7,79,-2536,-123,-137], [], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32878304, [0], [0,42266281,19017137,0,0,67284929,-336,50,-28,53,-13,119,-327,2376,31,0,-3,11,-145,-54,421,-2494,-123,-137], [], 0⟩]
def part95 : List Node := [
  ⟨80972418, 32193828, [0], [0,42266281,19017137,0,0,66580860,-209,-127,-368,285,-220,237,-65,1564,31,0,-1,48,-802,-167,-414,-2045,-123,-137], [], 0⟩]
def part96 : List Node := [
  ⟨81010864, 32173732, [0], [0,42266281,19017137,0,0,66560077,-354,49,331,-236,215,-22,-734,2577,31,0,-1,-33,570,-3,209,-2656,-123,-137], [], 0⟩]
def part97 : List Node := [
  ⟨81010874, 32173727, [0], [0,42266281,19017137,0,0,66560071,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part98 : List Node := [
  ⟨81010875, 32173726, [0], [0,42266281,19017137,0,0,66560071,-320,26,-17,26,-14,92,-422,2352,31,0,-1,5,-56,-29,224,-2527,-123,-137], [], 0⟩]
def part99 : List Node := [
  ⟨82369314, 31400849, [0], [0,42266281,19017137,0,0,65755758,-314,7,-18,22,-18,117,-341,2169,31,0,-2,7,-100,-44,181,-2364,-123,-137], [], 0⟩]
def part100 : List Node := [
  ⟨83000000, 30998894, [0], [0,42266281,19017137,0,0,65333540,-327,43,1,-5,4,82,-448,2405,31,0,-1,1,-26,-17,244,-2570,-123,-137], [], 0⟩]
def part101 : List Node := [
  ⟨83724007, 30501965, [0], [0,42266281,19017137,0,0,64807758,-345,62,22,-37,10,25,-609,2581,31,0,0,-15,247,-2,293,-2716,-123,-137], [], 0⟩]
def part102 : List Node := [
  ⟨85000000, 29528827, [0], [0,42266281,19017137,0,0,63765562,-334,63,14,-22,8,61,-517,2556,31,0,0,-2,22,-1,284,-2704,-123,-137], [], 0⟩]
def part103 : List Node := [
  ⟨85034730, 29500530, [0], [0,42266281,19017137,0,0,63735002,-334,63,13,-22,8,61,-517,2555,31,0,0,-2,21,-1,284,-2703,-123,-137], [], 0⟩]
def part104 : List Node := [
  ⟨86299775, 28400671, [0], [0,42266281,19017137,0,0,62535611,-332,54,5,-8,6,64,-510,2542,31,0,0,-1,10,1,278,-2693,-123,-137], [], 0⟩]
def part105 : List Node := [
  ⟨87517491, 27207309, [0], [0,42266281,19017137,0,0,61207676,-330,56,1,0,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25926168, [0], [0,42266281,19017137,0,0,59749223,-329,62,1,1,8,66,-504,2524,31,0,0,0,-1,0,268,-2681,-123,-137], [], 0⟩]
def part107 : List Node := [
  ⟨89804653, 24563802, [0], [0,42266281,19017137,0,0,58158192,-328,69,1,2,12,68,-502,2511,31,0,0,1,-7,2,261,-2673,-123,-137], [], 0⟩]
def part108 : List Node := [
  ⟨90871117, 23127607, [0], [0,42266281,19017137,0,0,56432391,-327,83,1,2,9,75,-484,2513,31,0,0,3,-57,5,265,-2673,-123,-137], [], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22944303, [0], [0,42266281,19017137,0,0,56208311,-329,63,1,1,8,66,-504,2524,31,0,0,0,-2,1,268,-2681,-123,-137], [], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21625846, [0], [0,42266281,19017137,0,0,54569461,-329,64,1,1,8,67,-504,2522,31,0,0,0,-2,1,267,-2680,-123,-137], [], 0⟩]
def part111 : List Node := [
  ⟨92100723, 21286257, [0], [0,42266281,19017137,0,0,54139316,-330,60,0,1,5,66,-505,2532,31,0,0,0,2,0,272,-2685,-123,-137], [], 0⟩]
def part112 : List Node := [
  ⟨92100733, 21286242, [0], [0,42266281,19017137,0,0,54139295,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part113 : List Node := [
  ⟨92100734, 21286240, [0], [0,42266281,19017137,0,0,54139293,-329,62,0,1,7,66,-504,2527,31,0,0,0,0,0,270,-2682,-123,-137], [], 0⟩]
def part114 : List Node := [
  ⟨92842859, 20067671, [0], [0,42266281,19017137,0,0,52566807,-329,63,0,2,8,66,-504,2524,31,0,0,0,-1,1,269,-2681,-123,-137], [], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18463161, [0], [0,42266281,19017137,0,0,50421545,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16823351, [0], [0,42266281,19017137,0,0,48130389,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15977742, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part118 : List Node := [
  ⟨95378771, 15160294, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13487122, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11818144, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10168969, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8556689, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part123 : List Node := [
  ⟨98411147, 7000124, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5520214, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4140584, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2888471, [0], [0,42266281,19017137,0,0,46905182,-330,58,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1796358, [0], [0,42266281,19017137,0,0,46905182,-330,54,0,1,4,66,-505,2534,31,0,0,0,3,-3,274,-2687,-123,-137], [], 0⟩]
def part128 : List Node := [
  ⟨99869662, 905123, [0], [0,42266281,19017137,0,0,46905182,-330,58,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271645, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part130 : List Node := [
  ⟨99978000, 192004, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120300, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77915, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41729, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22249, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11815, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6252, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1408, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part138 : List Node := [
  ⟨99999990, 160, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part139 : List Node := [
  ⟨99999999, 14, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
def part140 : List Node := [
  ⟨100000000, -4, [0], [0,42266281,19017137,0,0,46905182,-330,59,0,1,4,66,-505,2534,31,0,0,0,3,-1,274,-2686,-123,-137], [], 0⟩]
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
end Frankl.Grid.Finite08
#print axioms Frankl.Grid.Finite08.accepted
