module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Finite02
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -110748, [0], [0,0,0,15528097,8263487,0,231690,363864,-2207,51,313729,0,25533,-43324,105,1016], [], 0⟩]
def part01 : List Node := [
  ⟨1, -99071, [1], [1,2,0,15528097,8263487,8,417344,470783,-2807,71,-47256,-1431092,-6285,9159,1,-29], [], 0⟩]
def part02 : List Node := [
  ⟨10, -107436, [8], [10,13,0,15528095,8263486,71,417344,470783,-2807,71,313729,0,25533,-43324,105,1016], [], 0⟩]
def part03 : List Node := [
  ⟨100, -106779, [75], [83,118,0,15528075,8263476,643,417344,470783,-2807,71,313729,0,25533,-43324,105,1016], [], 0⟩]
def part04 : List Node := [
  ⟨500, -104316, [375], [389,555,0,15527986,8263431,3026,417344,470783,-2807,71,313729,0,25533,-43324,105,1016], [], 0⟩]
def part05 : List Node := [
  ⟨1000, -101559, [750], [756,1078,0,15527875,8263374,5882,417344,470783,-2807,71,313729,0,25533,-43324,105,1016], [], 0⟩]
def part06 : List Node := [
  ⟨2000, -96489, [1500], [1468,2093,0,15527653,8263261,11413,417344,470783,-2807,71,313729,0,25533,-43324,105,1016], [], 0⟩]
def part07 : List Node := [
  ⟨4000, -87910, [3000], [2842,4052,0,15527210,8263034,22102,417344,470783,-2807,71,313729,0,25533,-43324,105,1016], [], 0⟩]
def part08 : List Node := [
  ⟨8000, -73124, [6000], [5491,7830,0,15526322,8262582,42705,417344,470783,-2807,71,249611,0,20153,-3880,-344,-1955], [], 0⟩]
def part09 : List Node := [
  ⟨13000, -35404, [9750], [8698,12401,0,15525213,8262016,67639,532467,1410254,-18023,547,74205,0,-1170696,88556,-1158,-7196], [], 0⟩]
def part10 : List Node := [
  ⟨22000, -26003, [16500], [14293,20380,0,15523217,8260997,111154,-405525,-1778958,-1295177,59632,-43988,0,-30027,-293379,79332,-626887], [], 0⟩]
def part11 : List Node := [
  ⟨32595, 133, [24446], [20692,29504,0,15520867,8259798,160920,-507106,-1293560,-867549,-290211,-258224,0,-42877,335336,-36469,-870044], [], 0⟩]
def part12 : List Node := [
  ⟨130338, 1832, [97754], [75525,107687,0,15499184,8248733,587337,71472,495857,154317,22909,-269964,0,-51333,200179,212,-3767], [], 0⟩]
def part13 : List Node := [
  ⟨293102, 8196, [219826], [159582,227542,0,15463078,8230309,1241042,361051,92138,3767,590,-47256,-21083,-6285,9159,1,-29], [], 0⟩]
def part14 : List Node := [
  ⟨520674, 23440, [390506], [269827,384734,0,15412596,8204548,2098383,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part15 : List Node := [
  ⟨812758, 52525, [609568], [403891,575892,0,15347803,8171484,3140978,361051,92138,3767,590,-47256,21083,-6285,9159,1,-29], [], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100899, [876729], [559780,798167,0,15268784,8131161,4353292,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174298, [1191640], [735724,1049038,0,15175642,8083632,5721572,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278571, [1553890], [930111,1326207,0,15068498,8028957,7233282,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419544, [1963006], [1141444,1627537,0,14947492,7967208,8876770,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602892, [2418456], [1368310,1951017,0,14812782,7898467,10641062,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part21 : List Node := [
  ⟨3892861, 834028, [2919646], [1609366,2294728,0,14664544,7822821,12515702,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part22 : List Node := [
  ⟨4621229, 1117850, [3465922], [1863321,2656832,0,14502970,7740371,14490657,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1459468, [4056572], [2128929,3035552,0,14328272,7651224,16556241,361051,92138,3767,590,286703,0,24382,-13007,-1,-13], [], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1862502, [4690826], [2404984,3429167,0,14140676,7555495,18703058,361051,92138,3767,590,286703,0,24382,-13007,-1,-13], [], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2330646, [5367856], [2690307,3835997,0,13940429,7453310,20921957,361051,92138,3767,590,286703,0,24382,-13007,-1,-13], [], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2866066, [6086781], [2983750,4254406,0,13727790,7344802,23204005,361051,92138,3767,590,-25067,0,-3349,6112,1,-27], [], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3472777, [6846662], [3284187,4682788,0,13503037,7230112,25540445,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part28 : List Node := [
  ⟨10000000, 4024237, [7500000], [3535129,5040595,0,13309797,7131503,27491966,361051,92138,3767,590,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part29 : List Node := [
  ⟨10195347, 4151323, [7646510], [3590515,5119568,0,13266464,7109390,27922692,53389,24103,1794,264,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4901951, [8485281], [3901646,5563197,0,13018378,6982793,30342296,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5725058, [9361882], [4216512,6012151,0,12759103,6850486,32790940,-80158,-30628,61,-23,269097,0,18626,-28690,335,3620], [], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6619306, [10275169], [4534056,6464924,0,12488977,6712643,35260416,-80158,-30628,61,-23,269097,0,18626,-28690,335,3620], [], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7583951, [11223952], [4853238,6920032,0,12208352,6569442,37742623,-80158,-30628,61,-23,269097,0,18626,-28690,335,3620], [], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8519706, [12206995], [5173025,5828568,0,11917594,6421070,40229545,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9583372, [13223015], [5492399,5828568,0,11617083,6267721,42713243,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10706448, [14270687], [5810345,5828568,0,11307209,6109594,45185848,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part37 : List Node := [
  ⟨20464860, 11884404, [15348645], [6125861,5828568,0,10988378,5946897,47639547,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13111959, [16455485], [6437947,5828568,0,10661004,5779840,50066577,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14383097, [17589763], [6745609,5828568,0,10325515,5608642,52459203,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15691088, [18750000], [7047857,5828568,0,9982348,5433526,54809719,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part41 : List Node := [
  ⟨26579578, 17028514, [19934684], [7343699,5828568,0,9631950,5254720,57110425,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18387292, [21142269], [7632146,5828568,0,9274779,5072458,59353614,361051,92138,3767,590,269097,0,18626,-28690,335,3620], [], 0⟩]
def part43 : List Node := [
  ⟨29828242, 19758576, [22371181], [7912202,5828568,0,8911299,4886976,61531558,332081,113491,3912,613,220297,0,76120,-31201,321,3482], [], 0⟩]
def part44 : List Node := [
  ⟨31493092, 21078402, [23619819], [8182871,5828568,0,8541986,4698518,63636488,-595367,797089,8567,1349,-153879,0,24818,-91795,-1041,-7694], [], 0⟩]
def part45 : List Node := [
  ⟨33182072, 22469576, [24886554], [8443142,5828568,0,8167319,4507328,65660567,-4195167,5685113,68978,-3605,-1668120,0,-26121,-866777,-5503,-38919], [], 0⟩]
def part46 : List Node := [
  ⟨34892979, 24328353, [26169734], [8691998,5828568,0,7787789,4313656,67595869,1656385,13271307,136219,-7094,915852,0,-167118,-1693674,-10127,-70899], [], 0⟩]
def part47 : List Node := [
  ⟨36623583, 24575826, [27467687], [8928404,5828568,0,7403889,4117754,69434346,-4443662,4046179,52986,-2774,-2181022,0,15520,-614885,-4204,-29875], [], 0⟩]
def part48 : List Node := [
  ⟨38371627, 25432724, [28778720], [9151303,5828568,0,7016121,3919878,71167787,328575,174409,7479,-399,173518,0,26320,-7312,-530,-4111], [], 0⟩]
def part49 : List Node := [
  ⟨40000000, 26390608, [30000000], [9344280,5828568,0,6654899,3735549,72668530,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part50 : List Node := [
  ⟨40134833, 26468341, [30101125], [9359615,5828568,0,6624989,3720286,72787782,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part51 : List Node := [
  ⟨41910900, 27468897, [31433175], [9552223,5828568,0,6231004,3519238,74285659,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part52 : List Node := [
  ⟨43697514, 28428795, [32773136], [9727972,5828568,0,5834679,3316996,75652423,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part53 : List Node := [
  ⟨45492346, 29342098, [34119260], [9885654,5828568,0,5436532,3113824,76878678,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part54 : List Node := [
  ⟨47293055, 30203212, [35469791], [10023993,5828568,0,5037081,2909986,77954519,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part55 : List Node := [
  ⟨49097293, 31006999, [36822970], [10141638,5828568,0,4636847,2705750,78869414,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part56 : List Node := [
  ⟨50902707, 31748914, [38177030], [10237131,5828568,0,4236352,2501379,79612042,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part57 : List Node := [
  ⟨52706945, 32425151, [39530209], [10308889,5828568,0,3836118,2297142,80170094,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part58 : List Node := [
  ⟨54507654, 33032823, [40880740], [10355170,5828568,0,3436666,2093305,80530007,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part59 : List Node := [
  ⟨55000000, 33187060, [41250000], [10363150,5828568,0,3327449,2037572,80592066,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part60 : List Node := [
  ⟨56302486, 33570192, [42226864], [10374022,5828568,0,3038519,1890133,80676621,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part61 : List Node := [
  ⟨58089100, 33980177, [40318241], [9800556,5828568,0,2642194,1687891,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part62 : List Node := [
  ⟨59865167, 34313619, [37630651], [9084834,5828568,0,2248210,1486843,80679183,475769,54989,6075,-326,130691,0,211100,8640,-313,-2511], [], 0⟩]
def part63 : List Node := [
  ⟨60000000, 34343614, [37415292], [9028182,5828568,0,2218300,1471580,80679183,290641,28856,4809,-262,-47256,1431092,-6285,9159,1,-29], [], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34291780, [34780093], [8342523,5828568,7512784,1871136,1294424,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34300368, [34667676], [8313567,5828568,7512784,1857078,1287251,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34349123, [33998590], [8141691,5828568,7512784,1774640,1245183,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34449108, [32421992], [7739719,5828568,7512784,1588562,1150229,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34449109, [32421972], [7739714,5828568,7512784,1588560,1150228,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34449109, [32421970], [7739714,5828568,7512784,1588560,1150227,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34505865, [31358155], [7470741,5828568,7512784,1469309,1089375,80679183,475769,54989,6075,-326,246141,0,26653,11427,-417,-3317], [], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34657355, [30064998], [7146063,5828568,7512784,1330980,1018786,80679183,-561580,-5188799,671479,-44682,-323982,0,-59671,429154,12769,-64362], [], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34657355, [27585864], [6530028,5828568,7512784,1085409,893473,80679183,-512030,-1136999,850100,-104607,-287987,0,-53025,461451,-11376,-249084], [], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34657355, [23135873], [5442469,5828568,7512784,705879,699801,80679183,-505099,-1221616,83785,-72109,-314724,0,-58936,475415,-2685,178430], [], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34657355, [22603188], [5313645,5828568,7512784,665490,679191,80679183,-513028,-1149583,86371,-26590,-269691,0,-51915,326428,2397,-31743], [], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34657355, [21063098], [4942630,5828568,7512784,554575,622592,80679183,-515474,-1143566,79285,-28910,-268015,0,-51734,317242,3617,-26021], [], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34657355, [17513071], [4094698,5828568,7512784,331213,508611,80679183,-515379,-1143536,79249,-28618,-268063,0,-51738,317487,3568,-26134], [], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34657355, [15947846], [3723641,5828568,7512784,246653,465461,80679183,-512368,-1138413,74172,-21084,-274446,0,-55948,318034,15696,198031], [], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34651813, [15947802], [3723631,5828568,7512784,246651,465460,80679183,-80158,-30628,61,-23,-229392,0,786385,-54,12,1], [], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34657317, [15947798], [3723630,5828568,7512784,246650,465459,80679183,-524919,-892097,-42224,5221,-245118,0,-48043,185249,6885,26694], [], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34657355, [15456523], [3607477,5828568,7512784,221830,452794,80679183,-515264,-802368,-23612,2707,-241456,0,-46918,169149,4327,14897], [], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34657355, [15045566], [3510422,5828568,7512784,201694,442518,80679183,-543981,-762045,202527,99881,-248964,0,-47606,225304,4126,-67046], [], 0⟩]
def part82 : List Node := [
  ⟨70171758, 34657355, [8707955], [2023925,5828568,7512784,0,320153,80679183,-556612,-697801,334526,154148,-245229,0,-45121,121528,37689,459047], [], 0⟩]
def part83 : List Node := [
  ⟨71000000, 34626127, [0], [0,5828568,7512784,0,226397,80677227,-618116,-911394,-1408024,143057,-242914,0,-54669,-10390,45635,783702], [], 0⟩]
def part84 : List Node := [
  ⟨71810308, 34629112, [0], [0,5828568,7512784,0,134671,80650585,-916444,-2834847,545626,104941,-118012,0,-27837,57186,-99338,420071], [], 0⟩]
def part85 : List Node := [
  ⟨72958666, 34552974, [0], [0,5828568,7512784,0,4679,80557598,-208498,-2220367,339770,64375,-118962,0,-35655,-69354,-9106,-18626], [], 0⟩]
def part86 : List Node := [
  ⟨72958676, 34551820, [0], [0,5828568,7512784,0,4678,80557597,361051,92138,3767,590,-229392,0,786385,-54,12,1], [], 0⟩]
def part87 : List Node := [
  ⟨72958677, 34550549, [0], [0,5828568,7512784,0,4678,80557596,195219,-581178,101598,19162,-116490,0,-34190,-56676,-4125,-7024], [], 0⟩]
def part88 : List Node := [
  ⟨73420422, 34504663, [0], [0,5828568,7512784,0,0,80501261,-511009,-1296857,-151640,-25281,7903,0,-30469,-456968,1312,235523], [], 0⟩]
def part89 : List Node := [
  ⟨75000000, 34265706, [0], [0,5828568,7512784,0,0,80222027,-503598,-1406340,-80557,-6800,-120653,0,-35814,-67851,-11623,-30013], [], 0⟩]
def part90 : List Node := [
  ⟨76000000, 34052737, [0], [0,5828568,7512784,0,0,79972340,-458568,-970146,-19810,-1518,-122898,0,-33097,-32836,-3060,-9370], [], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33915035, [0], [0,5828568,7512784,0,0,79810481,-366786,-452468,-17215,-2368,-163452,0,-29936,75576,-947,-15487], [], 0⟩]
def part92 : List Node := [
  ⟨78000000, 33472916, [0], [0,5828568,7512784,0,0,79288566,-306711,-261885,-5671,-570,-130075,0,-24382,28769,-100,-4523], [], 0⟩]
def part93 : List Node := [
  ⟨78059353, 33452421, [0], [0,5828568,7512784,0,0,79264288,-286995,-215552,-4115,-420,-123661,0,-22553,25019,-73,-3303], [], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32878304, [0], [0,5828568,7512784,0,0,78581171,-268293,-181113,-3127,-326,-117451,0,-20869,22176,-56,-2528], [], 0⟩]
def part95 : List Node := [
  ⟨80972418, 32193828, [0], [0,5828568,7512784,0,0,77758898,-317684,-293847,-6933,-692,-133588,0,-25425,31307,-122,-5513], [], 0⟩]
def part96 : List Node := [
  ⟨81010864, 32173732, [0], [0,5828568,7512784,0,0,77734626,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part97 : List Node := [
  ⟨81010874, 32173727, [0], [0,5828568,7512784,0,0,77734619,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part98 : List Node := [
  ⟨81010875, 32173726, [0], [0,5828568,7512784,0,0,77734619,-334901,-356742,-10037,-995,-139019,0,-27099,36189,-174,-7949], [], 0⟩]
def part99 : List Node := [
  ⟨82369314, 31400849, [0], [0,5828568,7512784,0,0,76795272,-378567,-531386,-28641,-4030,-167577,0,-31138,86684,-1498,-25744], [], 0⟩]
def part100 : List Node := [
  ⟨83000000, 30998894, [0], [0,5828568,7512784,0,0,76302170,-331190,-341587,-9199,-913,-137856,0,-26735,35026,-160,-7291], [], 0⟩]
def part101 : List Node := [
  ⟨83724007, 30501965, [0], [0,5828568,7512784,0,0,75688117,-341786,-387720,-11976,-1187,-141164,0,-27782,38540,-206,-9471], [], 0⟩]
def part102 : List Node := [
  ⟨85000000, 29528827, [0], [0,5828568,7512784,0,0,74470950,-262024,-171137,-2863,-300,-115341,0,-20315,21343,-51,-2321], [], 0⟩]
def part103 : List Node := [
  ⟨85034730, 29500530, [0], [0,5828568,7512784,0,0,74435259,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part104 : List Node := [
  ⟨86299775, 28400671, [0], [0,5828568,7512784,0,0,73034506,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part105 : List Node := [
  ⟨87517491, 27207309, [0], [0,5828568,7512784,0,0,71483628,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25926168, [0], [0,5828568,7512784,0,0,69780321,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part107 : List Node := [
  ⟨89804653, 24563802, [0], [0,5828568,7512784,0,0,67922176,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part108 : List Node := [
  ⟨90871117, 23127607, [0], [0,5828568,7512784,0,0,65906636,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22944303, [0], [0,5828568,7512784,0,0,65644937,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21625846, [0], [0,5828568,7512784,0,0,63730945,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part111 : List Node := [
  ⟨92100723, 21286257, [0], [0,5828568,7512784,0,0,63228585,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part112 : List Node := [
  ⟨92100733, 21286242, [0], [0,5828568,7512784,0,0,63228561,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part113 : List Node := [
  ⟨92100734, 21286240, [0], [0,5828568,7512784,0,0,63228559,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part114 : List Node := [
  ⟨92842859, 20067671, [0], [0,5828568,7512784,0,0,61392073,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18463161, [0], [0,5828568,7512784,0,0,58886649,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16823351, [0], [0,5828568,7512784,0,0,56210839,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15977742, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part118 : List Node := [
  ⟨95378771, 15160294, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13487122, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11818144, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10168969, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8556689, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part123 : List Node := [
  ⟨98411147, 7000124, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5520214, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4140584, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2888471, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1796358, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part128 : List Node := [
  ⟨99869662, 905123, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271645, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part130 : List Node := [
  ⟨99978000, 192004, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120300, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77915, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41729, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22249, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11815, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6252, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1408, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part138 : List Node := [
  ⟨99999990, 160, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part139 : List Node := [
  ⟨99999999, 14, [0], [0,5828568,7512784,0,0,54779936,-80158,-30628,61,-23,-47256,0,-6285,9159,1,-29], [], 0⟩]
def part140 : List Node := [
  ⟨100000000, -4, [0], [0,5828568,7512784,0,0,54779936,-548436,-615587,-84689,-10551,-125343,0,-39453,-191714,-10007,-25021], [], 0⟩]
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
end Frankl.Grid.Finite02
#print axioms Frankl.Grid.Finite02.accepted
