module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Finite05
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -95016, [0], [0,0,0,3231676,6183215,0,0,0,0,3114,-22,1,1,8713,-781], [], 0⟩]
def part01 : List Node := [
  ⟨1, -94751, [1], [1,11,3,3231675,6183214,0,7,0,0,7194,3393,58,75,33446,1968], [], 0⟩]
def part02 : List Node := [
  ⟨10, -88964, [8], [4,93,26,3231675,6183214,0,61,0,0,16243,28249,-14,-22,479697,15632], [], 0⟩]
def part03 : List Node := [
  ⟨100, -94504, [75], [38,841,232,3231671,6183205,0,550,0,0,3522,319,6,8,11186,-507], [], 0⟩]
def part04 : List Node := [
  ⟨500, -93034, [375], [178,3958,1091,3231651,6183169,0,2588,0,0,3030,-109,-2,-3,8767,-853], [], 0⟩]
def part05 : List Node := [
  ⟨1000, -91430, [750], [347,7693,2120,3231626,6183124,0,5030,0,0,3030,-109,-2,-3,8767,-853], [], 0⟩]
def part06 : List Node := [
  ⟨2000, -88587, [1500], [673,14927,4113,3231576,6183033,0,9760,0,0,3030,-109,-2,-3,8767,-853], [], 0⟩]
def part07 : List Node := [
  ⟨4000, -83617, [3000], [1303,28906,7965,3231477,6182851,0,18900,0,0,2792,-79,-2,-3,8767,-853], [], 0⟩]
def part08 : List Node := [
  ⟨8000, -75022, [6000], [2519,55852,15391,3231278,6182487,0,36520,0,0,-4498,653,4,5,14051,-951], [], 0⟩]
def part09 : List Node := [
  ⟨13000, -65593, [9750], [3989,88462,24377,3231029,6182032,0,57842,0,0,-5367,2107,8,11,27350,-1205], [], 0⟩]
def part10 : List Node := [
  ⟨22000, -31334, [16500], [6555,145373,40059,3230582,6181214,0,95055,0,0,-70195,110568,2,3,1173869,-269118], [], 0⟩]
def part11 : List Node := [
  ⟨32595, 131, [24446], [9490,210460,57994,3230055,6180251,0,137613,0,0,-141773,270543,26,38,1849993,-44417], [], 0⟩]
def part12 : List Node := [
  ⟨130338, 1830, [97754], [34638,768152,211672,3225195,6171363,0,502269,0,0,21139,4360,0,0,-48139,8550], [], 0⟩]
def part13 : List Node := [
  ⟨293102, 8194, [219826], [73190,1623103,447262,3217103,6156563,0,1061293,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part14 : List Node := [
  ⟨520674, 23438, [390506], [123752,2744381,756242,3205789,6135870,0,1794460,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part15 : List Node := [
  ⟨812758, 52523, [609568], [185239,4107944,1131985,3191267,6109311,0,2686048,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100897, [876729], [256736,5693474,1568894,3173556,6076920,0,3722774,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174296, [1191640], [337430,7482986,2062012,3152681,6038741,0,4892877,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278569, [1553890], [426583,9460084,2606821,3128667,5994822,0,6185636,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419542, [1963006], [523508,11609528,3199122,3101546,5945221,0,7591086,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602890, [2418456], [627557,13916966,3834960,3071354,5890002,0,9099844,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part21 : List Node := [
  ⟨3892861, 834026, [2919646], [738114,16368723,4510566,3038130,5829238,0,10702966,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part22 : List Node := [
  ⟨4621229, 1094734, [3465922], [854587,18951677,5222325,3001917,5763008,0,12391875,0,0,-3117,-252,-159715,-227995,-3027,172], [], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1391907, [4056572], [976405,21653161,5966746,2962762,5691398,0,14158286,0,0,-559,-106,-378257,-771270,-2899,175], [], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1592510, [4690826], [1103014,24460887,6740443,2920717,5614501,0,15994165,-208670,826265,-559,-106,0,0,-2899,175], [], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2305334, [5367856], [1233874,27362885,7540117,2875836,5532418,0,17891685,-156736,328008,-559,-106,-1262941,-4989209,-2899,175], [], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2861595, [6086781], [1368458,30347472,8362550,2828178,5445256,0,19843208,-107534,534445,-559,-106,-1272202,-5580793,-2899,175], [], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3444964, [6846662], [1506249,33403197,9204586,2777805,5353129,0,21841245,391295,-772214,-559,-106,-596426,-5592946,-2899,175], [], 0⟩]
def part28 : List Node := [
  ⟨10000000, 4024235, [7500000], [1621340,35955503,9907899,2734495,5273918,0,23510114,995429,692638,-559,-106,532071,-5817658,-2899,175], [], 0⟩]
def part29 : List Node := [
  ⟨10195347, 4151321, [7646510], [1646742,36518830,10063130,2724782,5256155,0,23878455,83638,401178,-559,-106,-100199,-5719015,-2899,175], [], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4854370, [8485281], [1789439,39683321,10935137,2669180,5154463,0,25947611,77015,13078,-559,-106,2051740,-4536071,-2899,175], [], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5725056, [9361882], [1933848,42885792,11817610,2611069,5048185,0,28041601,256019,-549064,-559,-106,936714,-5912085,-2899,175], [], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6619831, [10275169], [2079485,46115509,12707591,2550527,4937458,0,30153406,0,0,-559,-106,284938,-1020580,-2899,175], [], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7584663, [11223952], [2225873,49361876,13602160,2487631,4822428,0,32276098,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8607285, [12206995], [2372540,41576263,14498428,2422464,4703245,0,34402821,0,0,-559,-106,-170101,-844158,-2899,175], [], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9712873, [13223015], [2519016,41576263,15393534,2355112,4580063,0,36526788,0,0,-559,-106,-498395,-612705,-2899,175], [], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10871190, [14270687], [2664838,41576263,16284642,2285661,4453044,0,38641268,0,0,-559,-106,-455326,-341309,-2899,175], [], 0⟩]
def part37 : List Node := [
  ⟨20464860, 12082831, [15348645], [2809545,41576263,17168937,2214202,4322352,0,40739581,0,0,-559,-106,-72985,-47664,-2899,175], [], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13344671, [16455485], [2952679,41576263,18043621,2140829,4188160,0,42815088,0,0,-559,-106,363738,249089,-2899,175], [], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14652633, [17589763], [3093785,41576263,18905905,2065636,4050640,0,44861173,0,0,-559,-106,529434,529604,-2899,175], [], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15995118, [18750000], [3232406,41576263,19753014,1988723,3909974,0,46871248,0,0,-559,-106,300639,775594,-2899,175], [], 0⟩]
def part41 : List Node := [
  ⟨26579578, 17366132, [19934684], [3368091,41576263,20582171,1910190,3766343,0,48838726,0,0,-559,-106,-152167,971022,-2899,175], [], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18751339, [21142269], [3500383,41576263,21390600,1830138,3619936,0,50757019,0,0,-559,-106,-42223,144517,-2899,175], [], 0⟩]
def part43 : List Node := [
  ⟨29828242, 20158962, [22371181], [3628827,41576263,22175514,1748672,3470944,0,52619516,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part44 : List Node := [
  ⟨31493092, 21532806, [23619819], [3752966,41576263,19209426,1665899,3319559,0,54419574,-256019,549064,-559,-106,-2015355,4353789,-2899,175], [], 0⟩]
def part45 : List Node := [
  ⟨33182072, 22955228, [24886554], [3872336,41576263,19209426,1581926,3165981,0,56150492,-77015,-13078,-559,-106,-758318,5726742,-2899,175], [], 0⟩]
def part46 : List Node := [
  ⟨34892979, 24328351, [26169734], [3986470,41576263,19209426,1496863,3010409,0,57805491,-83638,-401178,-559,-106,-897044,5927302,-2899,175], [], 0⟩]
def part47 : List Node := [
  ⟨36623583, 25669716, [27467687], [4094895,41576263,19209426,1410821,2853046,0,59377688,-995429,-692638,-559,-106,398191,5728631,-2899,175], [], 0⟩]
def part48 : List Node := [
  ⟨38371627, 26954575, [28778720], [4197124,41576263,19209426,1323912,2694097,0,60860063,-391295,772214,-559,-106,1387595,5486454,-2899,175], [], 0⟩]
def part49 : List Node := [
  ⟨40000000, 28066355, [30000000], [4285631,41576263,19209426,1242952,2546030,0,62143444,107534,-534445,-559,-106,1162480,5206425,-2899,175], [], 0⟩]
def part50 : List Node := [
  ⟨40134833, 28174519, [30101125], [4292664,41576263,19209426,1236248,2533769,0,62245424,156736,-328008,-559,-106,283712,5700582,-2899,175], [], 0⟩]
def part51 : List Node := [
  ⟨41910900, 29004258, [31433175], [4381001,41576263,19209426,1147946,2372272,0,63526352,208670,-826265,-559,-106,377445,873307,-2899,175], [], 0⟩]
def part52 : List Node := [
  ⟨43697514, 30111912, [32773136], [4461606,41576263,19209426,1059119,2209816,0,64695159,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part53 : List Node := [
  ⟨45492346, 31229948, [34119260], [4533925,41576263,19209426,969883,2046613,0,65743806,0,0,-473,-105,222622,339942,-2897,175], [], 0⟩]
def part54 : List Node := [
  ⟨47293055, 31956911, [35469791], [4597372,41576263,19209426,880355,1882875,0,66663826,0,0,-99401,-5721,29,40,-34473,-719], [], 0⟩]
def part55 : List Node := [
  ⟨49097293, 32604448, [36822970], [4651328,41576263,19209426,790652,1718816,0,67446210,0,0,-99401,-5721,29,40,-34473,-719], [], 0⟩]
def part56 : List Node := [
  ⟨50902707, 33171708, [38177030], [4695125,41576263,19209426,700890,1554650,0,68081279,0,0,-99401,-5721,29,40,-34473,-719], [], 0⟩]
def part57 : List Node := [
  ⟨52706945, 33656186, [39530209], [4728036,41576263,19209426,611187,1390592,0,68558504,0,0,-99401,-5721,29,40,-34473,-719], [], 0⟩]
def part58 : List Node := [
  ⟨54507654, 34056165, [40880740], [4749262,41576263,19209426,521659,1226854,0,68866288,0,0,-99401,-5721,29,40,-34473,-719], [], 0⟩]
def part59 : List Node := [
  ⟨55000000, 34150862, [41250000], [4752922,41576263,19209426,497181,1182085,0,68919359,0,0,-99401,-5721,29,40,-34473,-719], [], 0⟩]
def part60 : List Node := [
  ⟨56302486, 34370886, [42226864], [4757908,41576263,19209426,432424,1063651,0,68991667,0,0,-99401,-5721,29,40,-34473,-719], [], 0⟩]
def part61 : List Node := [
  ⟨58089100, 34562490, [40318241], [4494896,41576263,19209426,343597,901194,0,68993858,0,0,-1982315,-171946,2,2,-319447,-40264], [], 0⟩]
def part62 : List Node := [
  ⟨59865167, 34657353, [37630651], [4166639,41576263,19209426,255294,739697,0,68993858,0,0,410704,-1828931,12,18,-953931,-249586], [], 0⟩]
def part63 : List Node := [
  ⟨60000000, 34657353, [37415292], [4140656,41576263,19209426,248590,727437,0,68993858,0,0,-50542,-426182,0,0,-537135,-1419339], [], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34657353, [34780093], [3826188,41576263,19209426,170782,585132,0,68993858,0,0,-4629,-308126,3,4,-479679,-263780], [], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34657353, [34667676], [3812908,41576263,19209426,167631,579370,0,68993858,0,0,-3325,-152320,3,4,-308984,-111669], [], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34657353, [33998590], [3734079,41576263,19209426,149154,545578,0,68993858,0,0,-3940,-281697,3,4,-454020,-234576], [], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34657353, [32421992], [3549720,41576263,19209426,107449,469303,0,68993858,0,0,-3796,-240806,3,4,-414992,-192300], [], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34647832, [32421972], [3549718,41576263,19209426,107449,469302,0,68993858,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34657353, [32421970], [3549718,41576263,19209426,107449,469302,0,68993858,0,0,-55134,-104728,1,2,-567193,7071], [], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34657353, [31358155], [3426357,41576263,19209426,80721,420421,0,68993858,0,0,-71974,-59216,1,2,-682069,109481], [], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34657353, [30064998], [3277447,41576263,19209426,49718,363719,0,68993858,0,0,-92187,-11225,0,0,-707587,191378], [], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34657353, [27585864], [2994911,41576263,19209426,0,263057,0,68993858,0,0,-90085,361,2,3,-710851,205707], [], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34657353, [23135873], [2496117,41576263,19209426,0,107485,0,68993858,0,0,-84148,-3626,-3,-5,-1031538,225291], [], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34657353, [22603188], [2437033,41576263,19209426,0,90930,0,68993858,0,0,97719,-100863,0,0,-1137238,786840], [], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34650949, [21063098], [2266872,41576263,19209426,0,45465,0,68993858,0,0,-1654391,1153925,16,23,-233601,687412], [], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34642565, [17513071], [1877979,41576263,19209426,0,0,3283176,68993858,0,0,-17044,13663,0,1,5904,7278], [], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34610528, [15947846], [1707799,41576263,19209426,0,0,3283176,68993858,0,0,-17044,13663,0,1,5904,7278], [], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34610527, [15947802], [1707794,41576263,19209426,0,0,3283176,68993858,0,0,-17044,13663,0,1,5904,7278], [], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34610527, [15947798], [1707794,41576263,19209426,0,0,3283176,68993858,0,0,-17044,13663,0,1,5904,7278], [], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34604531, [15456523], [1654522,41576263,19209426,0,0,3283176,68993858,0,0,110825,343353,3,4,434519,22417], [], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34657353, [15045566], [1610009,41576263,19209426,0,0,3283176,68993858,0,0,2465262,745795,-26,-39,1913249,178932], [], 0⟩]
def part82 : List Node := [
  ⟨70171758, 34642701, [14034352], [1482314,41576263,19209426,0,0,3283176,68979273,0,0,489563,593647,3,4,1025530,276559], [], 0⟩]
def part83 : List Node := [
  ⟨71000000, 34598455, [14200000], [1481367,41576263,19209426,0,0,3283176,68935209,0,0,356151,142170,6,9,724875,20537], [], 0⟩]
def part84 : List Node := [
  ⟨71810308, 34525475, [14362062], [1479804,41576263,19209426,0,0,3283176,68862466,0,0,465706,144644,2,2,622644,27818], [], 0⟩]
def part85 : List Node := [
  ⟨72958666, 34369627, [14591733], [1476460,41576263,19209426,0,0,3283176,68706868,0,0,405221,100236,2,2,483973,18294], [], 0⟩]
def part86 : List Node := [
  ⟨72958676, 34369625, [14591735], [1476460,41576263,19209426,0,0,3283176,68706866,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part87 : List Node := [
  ⟨72958677, 34369625, [14591735], [1476460,41576263,19209426,0,0,3283176,68706866,0,0,236672,37331,1,2,216994,6451], [], 0⟩]
def part88 : List Node := [
  ⟨73420422, 34288992, [14684084], [1474727,41576263,19209426,0,0,3283176,68626223,0,0,36895,4031,1,1,24445,843], [], 0⟩]
def part89 : List Node := [
  ⟨75000000, 33931332, [15000000], [1467015,41576263,19209426,0,0,3283176,68267373,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part90 : List Node := [
  ⟨76000000, 33636253, [15200000], [1460623,41576263,19209426,0,0,3283176,67969887,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33451184, [15309397], [1456599,41576263,19209426,0,0,3283176,67782641,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part92 : List Node := [
  ⟨78000000, 32874167, [15600000], [1443981,41576263,19209426,0,0,3283176,67195489,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part93 : List Node := [
  ⟨78059353, 32847866, [15611871], [1443404,41576263,19209426,0,0,3283176,67168604,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32121341, [15907028], [1427352,41576263,19209426,0,0,3283176,66421637,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part95 : List Node := [
  ⟨80972418, 31272229, [16194484], [1408360,41576263,19209426,0,0,3283176,65537846,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part96 : List Node := [
  ⟨81010864, 31247491, [16202173], [1407803,41576263,19209426,0,0,3283176,65511919,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part97 : List Node := [
  ⟨81010874, 31247484, [16202175], [1407803,41576263,19209426,0,0,3283176,65511912,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part98 : List Node := [
  ⟨81010875, 31247484, [16202175], [1407803,41576263,19209426,0,0,3283176,65511911,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part99 : List Node := [
  ⟨82369314, 30301816, [16473863], [1386336,41576263,19209426,0,0,3283176,64512976,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part100 : List Node := [
  ⟨83000000, 29813464, [16600000], [1375120,41576263,19209426,0,0,3283176,63991011,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part101 : List Node := [
  ⟨83724007, 29288351, [16275993], [1325856,41576263,19209426,0,0,3283176,63424961,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part102 : List Node := [
  ⟨85000000, 28388085, [15000000], [1187796,41576263,19209426,0,0,3283176,62442574,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part103 : List Node := [
  ⟨85034730, 28361977, [14965270], [1184090,41576263,19209426,0,0,3283176,62413853,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part104 : List Node := [
  ⟨86299775, 27348551, [13700225], [1051065,41576263,19209426,0,0,3283176,61288630,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part105 : List Node := [
  ⟨87517491, 26249346, [12482509], [926800,41576263,19209426,0,0,3283176,60044330,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25066773, [11313708], [811277,41576263,19209426,0,0,3283176,58676199,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part107 : List Node := [
  ⟨89804653, 23804421, [10195347], [704446,41576263,19209426,0,0,3283176,57179660,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part108 : List Node := [
  ⟨90871117, 22467089, [9128883], [606222,41576263,19209426,0,0,3283176,55550269,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22295882, [9000000], [594607,41576263,19209426,0,0,3283176,55338208,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21060821, [8115708], [516487,41576263,19209426,0,0,3283176,53783667,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part111 : List Node := [
  ⟨92100723, 20741674, [7899277], [497799,41576263,19209426,0,0,3283176,53374605,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part112 : List Node := [
  ⟨92100733, 20741660, [7899267], [497799,41576263,19209426,0,0,3283176,53374586,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part113 : List Node := [
  ⟨92100734, 20741658, [7899266], [497799,41576263,19209426,0,0,3283176,53374584,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part114 : List Node := [
  ⟨92842859, 19592922, [7157141], [435089,41576263,19209426,0,0,3283176,51875510,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18072005, [6254434], [361842,41576263,19209426,0,0,3283176,49821402,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16508002, [5408762], [296527,41576263,19209426,0,0,3283176,47616782,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15697786, [5000000], [266206,41576263,19209426,0,0,3283176,46433561,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part118 : List Node := [
  ⟨95378771, 14912223, [4621229], [238890,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13297392, [3892861], [188639,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11677731, [3224608], [145450,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10069052, [2617341], [108958,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8488916, [2071853], [78760,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part123 : List Node := [
  ⟨98411147, 6956839, [1588853], [54413,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5494650, [1168972], [35429,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4127010, [812758], [21272,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2882290, [520674], [11355,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1794150, [293102], [5032,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part128 : List Node := [
  ⟨99869662, 904616, [130338], [1586,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271604, [32595], [217,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part130 : List Node := [
  ⟨99978000, 191983, [22000], [123,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120291, [13000], [58,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77910, [8000], [29,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41726, [4000], [10,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22246, [2000], [4,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11813, [1000], [1,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6250, [500], [1,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1406, [100], [0,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part138 : List Node := [
  ⟨99999990, 158, [10], [0,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part139 : List Node := [
  ⟨99999999, 12, [1], [0,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
def part140 : List Node := [
  ⟨100000000, -6, [0], [0,41576263,19209426,0,0,3283176,46845779,0,0,-559,-106,0,0,-2899,175], [], 0⟩]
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
end Frankl.Grid.Finite05
#print axioms Frankl.Grid.Finite05.accepted
