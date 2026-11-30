module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Finite09
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -4, [0], [0,0,0,0,12290249,6816217,0,799175,0,0,0,0,158941,1160555,0,-2933,0,-914,0,0,-84703,-704951], [], 0⟩]
def part01 : List Node := [
  ⟨1, -4, [1], [1,9,0,0,12290248,6816217,8,1978871,0,0,0,0,-878820,83176,0,-2174,0,-569,0,0,6953,-2357], [], 0⟩]
def part02 : List Node := [
  ⟨10, -6770, [8], [4,78,0,0,12290247,6816216,65,735778,0,0,0,0,195101,314,0,-2406,0,-728,0,0,-641635,383315], [], 0⟩]
def part03 : List Node := [
  ⟨100, -12177, [75], [35,703,0,0,12290231,6816207,588,688542,0,0,0,0,86170,669,0,-4236,0,20291,0,0,595,-209], [], 0⟩]
def part04 : List Node := [
  ⟨500, -15146, [375], [165,3308,0,0,12290158,6816168,2766,161321,0,0,0,0,13290,33,0,-57882,0,-131181,0,0,166,45], [], 0⟩]
def part05 : List Node := [
  ⟨1000, -12885, [750], [321,6430,0,0,12290068,6816120,5377,161321,0,0,0,0,13290,33,0,45956,0,-163557,0,0,161,43], [], 0⟩]
def part06 : List Node := [
  ⟨2000, -9078, [1500], [623,12477,0,0,12289887,6816022,10433,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part07 : List Node := [
  ⟨4000, -2036, [3000], [1207,24161,0,0,12289526,6815827,20203,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part08 : List Node := [
  ⟨8000, 5, [6000], [2332,46685,0,0,12288803,6815438,39037,165786,16,0,1,1,13154,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part09 : List Node := [
  ⟨13000, 20, [9750], [3694,73943,0,0,12287899,6814951,61829,158690,-16,0,-1,-1,13545,33,0,-412,0,-104,0,0,158,44], [], 0⟩]
def part10 : List Node := [
  ⟨22000, 61, [16500], [6070,121514,0,0,12286272,6814075,101606,300442,0,0,0,0,22234,9,0,-774,0,-208,0,0,-25,131], [], 0⟩]
def part11 : List Node := [
  ⟨32595, 133, [24446], [8787,175918,0,0,12284357,6813043,147098,493320,0,0,0,0,41485,33,0,-1296,0,-370,0,0,-806,496], [], 0⟩]
def part12 : List Node := [
  ⟨130338, 1832, [97754], [32073,642079,0,0,12266691,6803525,536888,180001,0,0,0,0,14400,30,0,-456,0,-116,0,0,140,53], [], 0⟩]
def part13 : List Node := [
  ⟨293102, 8196, [219826], [67770,1356710,0,0,12237274,6787676,1134443,161373,0,0,0,0,13290,33,0,-407,0,-103,0,0,160,43], [], 0⟩]
def part14 : List Node := [
  ⟨520674, 23440, [390506], [114587,2293957,0,0,12196143,6765517,1918143,161323,0,0,0,0,13290,33,0,-406,0,-102,0,0,160,43], [], 0⟩]
def part15 : List Node := [
  ⟨812758, 52525, [609568], [171520,3433724,0,0,12143352,6737075,2871184,161323,0,0,0,0,13290,33,0,-407,0,-103,0,0,160,43], [], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100899, [876729], [237721,4759028,0,0,12078970,6702389,3979366,161323,0,0,0,0,13290,33,0,-407,0,-103,0,0,160,43], [], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174298, [1191640], [312438,6254836,0,0,12003081,6661503,5230117,161322,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278571, [1553890], [394988,7907441,0,0,11915784,6614471,6611979,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419544, [1963006], [484734,9704105,0,0,11817193,6561355,8114300,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602892, [2418456], [581077,11632834,0,0,11707436,6502222,9727048,161321,-1,0,0,0,13290,33,0,-406,0,-103,0,-1,160,43], [], 0⟩]
def part21 : List Node := [
  ⟨3892861, 834028, [2919646], [683446,13682194,0,0,11586657,6437151,11440666,161322,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part22 : List Node := [
  ⟨4621229, 1118013, [3465922], [791292,15841219,0,0,11455013,6366227,13245981,161321,1,0,0,0,13290,33,0,-406,0,-103,0,1,160,43], [], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1459468, [4056572], [904088,18099320,0,0,11312675,6289541,15134142,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1862502, [4690826], [1021319,20446226,0,0,11159829,6207194,17096558,-386027,0,0,0,0,-22008,-2018,0,865,0,193,0,0,-1022,-2296], [], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2324258, [5367856], [1142487,22871931,0,0,10996674,6119294,19124865,-994946,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2864454, [6086781], [1267103,25366671,0,0,10823424,6025954,21210896,-994946,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3473192, [6846662], [1394689,27920872,0,0,10640304,5927296,23346647,161321,1395022,-406781,-322598,-39185,13290,33,0,-406,0,-103,1,0,160,43], [], 0⟩]
def part28 : List Node := [
  ⟨10000000, 3999907, [7500000], [1501256,30054279,0,0,10482859,5842472,25130542,161321,-46434,45486,57746,539752,13290,33,4827,-406,-54679,-103,-29770,-2292122,160,43], [], 0⟩]
def part29 : List Node := [
  ⟨10195347, 4151323, [7646510], [1524776,30525150,0,0,10447552,5823450,25524271,161320,3360885,-40413,-16956,40999,13290,33,635229,-406,806230,-103,16096,-34346,160,43], [], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4852652, [8485281], [1656904,33170266,0,0,10245421,5714550,27736043,161321,800251,148258,730497,-63122,13290,33,-3198,-406,-29419,-103,1321892,-50605,160,43], [], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5725058, [9361882], [1790617,35847130,0,0,10034173,5600739,29974360,161321,466979,1532955,-158617,-18907,13290,33,-619229,-406,1387748,-103,16291,-71683,160,43], [], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6619833, [10275169], [1925468,38546767,0,0,9814084,5482164,32231721,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7584665, [11223952], [2061014,41260321,0,0,9585441,5358981,34500719,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8617127, [12206995], [2196818,34752528,0,0,9348543,5231350,36774026,161321,578546,-223139,-1402,2205,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9713984, [13223015], [2332445,34752528,0,0,9103697,5099437,39044387,161321,-578546,223139,1402,-2205,13290,33,623483,-406,-858915,-103,-8147,35603,160,43], [], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10871192, [14270687], [2467467,34752528,0,0,8851223,4963415,41304607,161321,-466979,-1532955,158617,18907,13290,33,9593,-406,39236,-103,-1313073,49816,160,43], [], 0⟩]
def part37 : List Node := [
  ⟨20464860, 12035856, [15348645], [2601456,34752528,0,0,8591451,4823461,43547546,161322,-800251,-148258,-730497,63122,13290,33,-656107,-406,-1344616,-103,-33149,71212,160,43], [], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13346523, [16455485], [2733989,34752528,0,0,8324719,4679757,45766106,161322,-3360885,40413,16956,-40999,13290,33,5401,-406,54416,-103,29860,2292124,160,43], [], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14507748, [17589763], [2864644,34752528,0,0,8051375,4532491,47953217,161322,46434,-45486,-57746,-539752,13290,33,0,-406,0,-103,-1,0,160,43], [], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15803888, [18750000], [2992998,34752528,0,0,7771775,4381854,50101836,161322,-1395022,406781,322598,39185,13290,33,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part41 : List Node := [
  ⟨26579578, 16985054, [19934684], [3118633,34752528,0,0,7486284,4228043,52204922,-994948,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18165527, [21142269], [3241127,34752528,0,0,7195273,4071259,54255433,-994950,2,0,0,0,-44369,-2866,0,2383,0,498,0,-1,-1593,-3416], [], 0⟩]
def part43 : List Node := [
  ⟨29828242, 19344003, [22371181], [3360058,34752528,0,0,6899123,3911706,56246302,-994997,39,0,0,10,-44370,-2866,-5,2384,-6,498,-1,-31,-1593,-3416], [], 0⟩]
def part44 : List Node := [
  ⟨31493092, 20515355, [23619819], [3475002,34752528,0,0,6598220,3749592,58170429,-995021,-100,5,2,38,-44370,-2866,-12,2384,-9,498,0,57,-1593,-3416], [], 0⟩]
def part45 : List Node := [
  ⟨33182072, 21674283, [24886554], [3585531,34752528,0,0,6292956,3585128,60020650,-994624,-96,-4,-10,-78,-44364,-2866,-12,2383,-9,498,0,61,-1593,-3416], [], 0⟩]
def part46 : List Node := [
  ⟨34892979, 22815382, [26169734], [3691213,34752528,0,0,5983728,3418530,61789719,-994830,-98,0,-2,-19,-44367,-2866,-5,2383,-3,498,1,65,-1593,-3416], [], 0⟩]
def part47 : List Node := [
  ⟨36623583, 23933140, [27467687], [3791606,34752528,0,0,5670941,3250013,63470279,-994938,4,0,0,0,-44369,-2866,2,2383,1,498,0,-2,-1593,-3416], [], 0⟩]
def part48 : List Node := [
  ⟨38371627, 25022035, [28778720], [3886265,34752528,0,0,5355001,3079798,65054827,-994863,158,-2,8,19,-44360,-2865,34,2383,28,498,2,-84,-1592,-3415], [], 0⟩]
def part49 : List Node := [
  ⟨40000000, 25997566, [30000000], [3968216,34752528,0,0,5060691,2921236,66426663,-994791,317,-1,9,53,-44352,-2865,25,2383,17,498,-1,-202,-1592,-3415], [], 0⟩]
def part50 : List Node := [
  ⟨40134833, 26076590, [30101125], [3974728,34752528,0,0,5036321,2908107,66535673,-994879,121,-2,6,15,-44362,-2865,26,2383,22,498,1,-64,-1593,-3415], [], 0⟩]
def part51 : List Node := [
  ⟨41910900, 27091417, [31433175], [4056522,34752528,0,0,4715317,2735163,67904889,-994780,41,0,2,6,-44360,-2865,6,2383,5,498,0,-24,-1592,-3415], [], 0⟩]
def part52 : List Node := [
  ⟨43697514, 28061307, [32773136], [4131158,34752528,0,0,4392406,2561192,69154255,-994698,-295,3,-9,-35,-44366,-2866,-35,2383,-27,498,-1,178,-1593,-3416], [], 0⟩]
def part53 : List Node := [
  ⟨45492346, 28981297, [34119260], [4198120,34752528,0,0,4068010,2386421,70275180,-994851,-96,2,-5,-11,-44368,-2866,-23,2383,-20,498,-1,49,-1593,-3416], [], 0⟩]
def part54 : List Node := [
  ⟨47293055, 29846747, [35469791], [4256868,34752528,0,0,3742552,2211078,71258612,-994940,-2,0,0,0,-44369,-2866,0,2383,0,498,0,1,-1593,-3416], [], 0⟩]
def part55 : List Node := [
  ⟨49097293, 30653449, [36822970], [4306828,34752528,0,0,3416455,2035391,72094922,-994947,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part56 : List Node := [
  ⟨50902707, 31397729, [38177030], [4347381,34752528,0,0,3090147,1859590,72773762,-994956,0,0,0,0,-44370,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part57 : List Node := [
  ⟨52706945, 32076579, [39530209], [4377854,34752528,0,0,2764051,1683903,73283880,-994952,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part58 : List Node := [
  ⟨54507654, 32687799, [40880740], [4397508,34752528,0,0,2438592,1508560,73612878,-994943,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part59 : List Node := [
  ⟨55000000, 32843246, [41250000], [4400897,34752528,0,0,2349606,1460618,73669607,-994944,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part60 : List Node := [
  ⟨56302486, 33230193, [42226864], [4405514,34752528,0,0,2114196,1333789,73746899,-994944,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part61 : List Node := [
  ⟨58089100, 33693535, [40318241], [4161981,34752528,0,0,1791286,1159818,73749241,-994945,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part62 : List Node := [
  ⟨59865167, 34087835, [37630651], [3858037,34752528,0,0,1470281,986875,73749241,-994946,0,0,0,0,-44369,-2866,0,29639,0,49849,0,0,-1019,-2283], [], 0⟩]
def part63 : List Node := [
  ⟨60000000, 34089505, [37415292], [3833979,34752528,0,0,1445912,973745,73749241,-933177,0,0,0,0,-61426,-2074,0,5326,0,-23647,0,0,156,43], [], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34174804, [34780093], [3542802,34752528,6792658,0,1163055,821354,73749241,-994946,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34185524, [34667676], [3530505,34752528,6792658,0,1151601,815183,73749241,-994946,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34246765, [33998590], [3457515,34752528,6792658,0,1084434,778996,73749241,-994945,0,0,0,0,-44369,-2866,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34374832, [32421992], [3286810,34752528,6792658,0,932824,697316,73749241,-994945,0,0,0,0,-44369,-2866,0,2384,0,498,0,0,-1593,-3416], [], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34374896, [32421972], [3286808,34752528,6792658,0,932823,697315,73749241,-994946,0,0,0,0,-44369,-2866,0,42056,0,144391,0,0,-17,-308], [], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34373654, [32421970], [3286808,34752528,6792658,0,932822,697314,73749241,-928631,0,0,0,0,-62681,-2016,0,2383,0,498,0,0,-1593,-3416], [], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34384685, [31358155], [3172584,34752528,6792658,0,835662,644968,73749241,-921148,0,0,0,0,-64747,-1920,0,-52824,0,140629,0,0,159,43], [], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34396517, [30064998], [3034703,34752528,6792658,0,722956,584247,73749241,-885346,0,0,0,0,-69718,-2034,0,5377,0,-25180,0,0,165,10], [], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34450820, [27585864], [2773093,34752528,6792658,6183440,522874,476452,73749241,-405370,0,0,0,0,-114817,-6070,0,31,0,-1088,0,0,-3381,-7931], [], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34657355, [23135873], [2311242,34752528,6792658,6183440,213646,309853,73749241,4665410,1,0,0,0,-295228,-8918,0,-14296,0,-6123,0,-1,-5685,-12165], [], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34657355, [22603188], [2256534,34752528,6792658,6183440,180739,292124,73749241,944746,0,0,0,0,102562,-1951518,0,-2241,0,-652,0,0,-8152,-538354], [], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34657355, [21063098], [2098976,34752528,6792658,6183440,90369,243436,73749241,810115,0,0,0,0,152171,-817214,0,-2224,0,-640,0,0,92807,-847928], [], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34657355, [17513071], [1738887,34752528,6792658,6183440,0,145389,73749241,843740,0,0,0,0,121165,17843,0,-2223,0,-621,0,0,210474,-43386], [], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34657355, [15947846], [1581311,34752528,6792658,6183440,0,108271,73749241,841703,0,0,0,0,120561,9535,0,-2251,0,-639,0,0,52813,11446], [], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34657355, [15947802], [1581306,34752528,6792658,6183440,0,108270,73749241,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34657355, [15947798], [1581306,34752528,6792658,6183440,0,108270,73749241,840790,0,0,0,0,120398,8126,0,-2248,0,-637,0,0,50111,9964], [], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34657315, [15456523], [1531980,34752528,6792658,6183440,0,97375,73749241,837059,0,0,0,0,119346,4731,0,-2237,0,-634,0,0,40059,6031], [], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34657355, [15045566], [1490763,34752528,6792658,6183440,0,88535,73749241,826978,0,0,0,0,130397,122501,0,-2016,0,-548,0,0,37328,245668], [], 0⟩]
def part82 : List Node := [
  ⟨70171758, 34657355, [8707955], [859496,34752528,6792658,6183440,0,0,73749241,881907,0,0,0,0,92841,-257259,0,-2246,0,-671,0,0,100924,4304], [], 0⟩]
def part83 : List Node := [
  ⟨71000000, 34655674, [0], [0,34752528,6792658,6183440,0,0,73747453,842660,0,0,0,0,120907,1722262,0,-2270,0,-623,0,0,162136,1593861], [], 0⟩]
def part84 : List Node := [
  ⟨71810308, 34632789, [0], [0,34752528,6792658,6183440,0,0,73723100,824102,0,0,0,0,115763,1917,0,-2201,0,-622,0,0,23403,2526], [], 0⟩]
def part85 : List Node := [
  ⟨72958666, 34552974, [0], [0,34752528,6792658,6183440,0,0,73638099,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part86 : List Node := [
  ⟨72958676, 34552973, [0], [0,34752528,6792658,6183440,0,0,73638098,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part87 : List Node := [
  ⟨72958677, 34552973, [0], [0,34752528,6792658,6183440,0,0,73638098,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part88 : List Node := [
  ⟨73420422, 34504663, [0], [0,34752528,6792658,6183440,0,0,73586602,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part89 : List Node := [
  ⟨75000000, 34265706, [0], [0,34752528,6792658,6183440,0,0,73331352,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part90 : List Node := [
  ⟨76000000, 34052737, [0], [0,34752528,6792658,6183440,0,0,73103112,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33915035, [0], [0,34752528,6792658,6183440,0,0,72955156,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part92 : List Node := [
  ⟨78000000, 33472916, [0], [0,34752528,6792658,6183440,0,0,72478071,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part93 : List Node := [
  ⟨78059353, 33452421, [0], [0,34752528,6792658,6183440,0,0,72455879,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32878304, [0], [0,34752528,6792658,6183440,0,0,71831438,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part95 : List Node := [
  ⟨80972418, 32193828, [0], [0,34752528,6792658,6183440,0,0,71079794,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part96 : List Node := [
  ⟨81010864, 32173732, [0], [0,34752528,6792658,6183440,0,0,71057607,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part97 : List Node := [
  ⟨81010874, 32173727, [0], [0,34752528,6792658,6183440,0,0,71057601,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part98 : List Node := [
  ⟨81010875, 32173726, [0], [0,34752528,6792658,6183440,0,0,71057600,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part99 : List Node := [
  ⟨82369314, 31400849, [0], [0,34752528,6792658,6183440,0,0,70198939,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part100 : List Node := [
  ⟨83000000, 30998894, [0], [0,34752528,6792658,6183440,0,0,69748192,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part101 : List Node := [
  ⟨83724007, 30501965, [0], [0,34752528,6792658,6183440,0,0,69186883,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part102 : List Node := [
  ⟨85000000, 29528827, [0], [0,34752528,6792658,6183440,0,0,68074264,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part103 : List Node := [
  ⟨85034730, 29500530, [0], [0,34752528,6792658,6183440,0,0,68041639,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part104 : List Node := [
  ⟨86299775, 28400671, [0], [0,34752528,6792658,6183440,0,0,66761204,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part105 : List Node := [
  ⟨87517491, 27207309, [0], [0,34752528,6792658,6183440,0,0,65343539,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25926168, [0], [0,34752528,6792658,6183440,0,0,63786537,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part107 : List Node := [
  ⟨89804653, 24563802, [0], [0,34752528,6792658,6183440,0,0,62087998,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part108 : List Node := [
  ⟨90871117, 23127607, [0], [0,34752528,6792658,6183440,0,0,60245583,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22944303, [0], [0,34752528,6792658,6183440,0,0,60006362,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21625846, [0], [0,34752528,6792658,6183440,0,0,58256773,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part111 : List Node := [
  ⟨92100723, 21286257, [0], [0,34752528,6792658,6183440,0,0,57797563,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part112 : List Node := [
  ⟨92100733, 21286242, [0], [0,34752528,6792658,6183440,0,0,57797541,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part113 : List Node := [
  ⟨92100734, 21286240, [0], [0,34752528,6792658,6183440,0,0,57797539,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part114 : List Node := [
  ⟨92842859, 20067671, [0], [0,34752528,6792658,6183440,0,0,56118798,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18463161, [0], [0,34752528,6792658,6183440,0,0,53828578,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16823351, [0], [0,34752528,6792658,6183440,0,0,51382606,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15977742, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part118 : List Node := [
  ⟨95378771, 15160294, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13487122, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11818144, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10168969, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8556689, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part123 : List Node := [
  ⟨98411147, 7000124, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5520214, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4140584, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2888471, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1796358, [0], [0,34752528,6792658,6183440,0,0,50074611,161322,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part128 : List Node := [
  ⟨99869662, 905123, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271645, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part130 : List Node := [
  ⟨99978000, 192004, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120300, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77915, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41729, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22249, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11815, [0], [0,34752528,6792658,6183440,0,0,50074611,161320,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6252, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1408, [0], [0,34752528,6792658,6183440,0,0,50074611,161320,2,0,0,0,13290,33,0,-406,0,-103,0,-1,160,43], [], 0⟩]
def part138 : List Node := [
  ⟨99999990, 160, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part139 : List Node := [
  ⟨99999999, 14, [0], [0,34752528,6792658,6183440,0,0,50074611,161321,0,0,0,0,13290,33,0,-406,0,-103,0,0,160,43], [], 0⟩]
def part140 : List Node := [
  ⟨100000000, -4, [0], [0,34752528,6792658,6183440,0,0,50074611,939832,0,0,0,0,-14707,-410,0,-2784,0,-1217,0,0,617,-350], [], 0⟩]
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
end Frankl.Grid.Finite09
#print axioms Frankl.Grid.Finite09.accepted
