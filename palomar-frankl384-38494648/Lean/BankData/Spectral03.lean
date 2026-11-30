module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Spectral03
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, -6, [0], [5641129,62008411], [-13092945,6261428,1918048,1934393], 0⟩]
def part01 : List Node := [
  ⟨1, -6, [0], [5641141,62008395], [-13092957,6261422,1918056,1934391], 0⟩]
def part02 : List Node := [
  ⟨10, -6, [7], [5641099,62008244], [-13093019,6261303,1918052,1934408], 0⟩]
def part03 : List Node := [
  ⟨100, -6, [75], [5640787,62006950], [-13093560,6260321,1918045,1934539], 0⟩]
def part04 : List Node := [
  ⟨500, -6, [375], [5639601,62001886], [-13095671,6256547,1918032,1935025], 0⟩]
def part05 : List Node := [
  ⟨1000, -6, [750], [5638232,61996035], [-13098094,6252230,1918013,1935570], 0⟩]
def part06 : List Node := [
  ⟨2000, -6, [1500], [5635650,61985007], [-13102637,6244158,1917971,1936572], 0⟩]
def part07 : List Node := [
  ⟨4000, -4, [3000], [5630804,61964299], [-13111117,6229140,1917881,1938402], 0⟩]
def part08 : List Node := [
  ⟨8000, 3, [6000], [5621741,61925581], [-13126864,6201356,1917690,1941714], 0⟩]
def part09 : List Node := [
  ⟨13000, 18, [9750], [5611062,61879952], [-13145303,6168936,1917438,1945496], 0⟩]
def part10 : List Node := [
  ⟨22000, 59, [16500], [5592882,61802277], [-13176487,6114304,1916964,1951726], 0⟩]
def part11 : List Node := [
  ⟨32595, 131, [24446], [5572567,61715470], [-13211115,6053860,1916385,1958460], 0⟩]
def part12 : List Node := [
  ⟨130338, 1830, [97753], [5408115,61012788], [-13486414,5578198,1910586,2007902], 0⟩]
def part13 : List Node := [
  ⟨293102, 8194, [219826], [5171283,60000702], [-13873714,4918185,1900208,2069831], 0⟩]
def part14 : List Node := [
  ⟨520674, 23438, [390505], [4874781,58733347], [-14348664,4118979,1885041,2137406], 0⟩]
def part15 : List Node := [
  ⟨812758, 52523, [609568], [4527649,57249113], [-14893986,3212578,1864960,2205887], 0⟩]
def part16 : List Node := [
  ⟨1168972, 100897, [876729], [4137004,55578128], [-15496115,2224064,1839894,2271673], 0⟩]
def part17 : List Node := [
  ⟨1588853, 174296, [1191639], [3708789,53745385], [-16143795,1174223,1809816,2331888], 0⟩]
def part18 : List Node := [
  ⟨2071853, 278569, [1553889], [3248126,51772388], [-16827329,80904,1774722,2384177], 0⟩]
def part19 : List Node := [
  ⟨2617341, 419542, [1963005], [2759574,49678107], [-17538159,-1040173,1734642,2426579], 0⟩]
def part20 : List Node := [
  ⟨3224608, 602890, [2418456], [2247245,47479563], [-18268601,-2174930,1689630,2457450], 0⟩]
def part21 : List Node := [
  ⟨3892861, 834026, [2919645], [1714926,45192261], [-19011650,-3310574,1639765,2475407], 0⟩]
def part22 : List Node := [
  ⟨4621229, 1118011, [3465921], [1166106,42830450], [-19760858,-4435380,1585146,2479301], 0⟩]
def part23 : List Node := [
  ⟨5408762, 1459466, [4056571], [604064,40407344], [-20510242,-5538507,1525894,2468178], 0⟩]
def part24 : List Node := [
  ⟨6254434, 1862499, [4690825], [31884,37935263], [-21254218,-6609877,1462154,2441270], 0⟩]
def part25 : List Node := [
  ⟨7157141, 2330643, [5367855], [-547511,35425758], [-21987542,-7640079,1394093,2397974], 0⟩]
def part26 : List Node := [
  ⟨8115708, 2866800, [6086781], [-1131347,32889689], [-22705280,-8620300,1321894,2337842], 0⟩]
def part27 : List Node := [
  ⟨9128883, 3473190, [6846662], [-1716959,30337309], [-23402767,-9542257,1245770,2260575], 0⟩]
def part28 : List Node := [
  ⟨10000000, 4024235, [7500000], [-2196965,28237842], [-23956791,-10249687,1180544,2184267], 0⟩]
def part29 : List Node := [
  ⟨10195347, 4151321, [7646510], [-2301807,27778302], [-24075590,-10398166,1165951,2166011], 0⟩]
def part30 : List Node := [
  ⟨11313708, 4901949, [8485281], [-2883447,25221839], [-24719563,-11180700,1082691,2054123], 0⟩]
def part31 : List Node := [
  ⟨12482509, 5725055, [9361881], [-3459521,22676609], [-25330717,-11882960,996268,1925013], 0⟩]
def part32 : List Node := [
  ⟨13700225, 6619831, [10275168], [-4027764,20150844], [-25905281,-12498457,906981,1778909], 0⟩]
def part33 : List Node := [
  ⟨14965270, 7584663, [11223952], [-4585982,17652345], [-26439678,-13021096,815157,1616162], 0⟩]
def part34 : List Node := [
  ⟨16275993, 8617125, [12206994], [-5132052,15188503], [-26930513,-13445156,721146,1437240], 0⟩]
def part35 : List Node := [
  ⟨17630686, 9713981, [13223014], [-5663925,12766308], [-27374567,-13765285,625325,1242730], 0⟩]
def part36 : List Node := [
  ⟨19027582, 10871190, [14270686], [-6179610,10392366], [-27768794,-13976491,528098,1033335], 0⟩]
def part37 : List Node := [
  ⟨20464860, 12083910, [15348645], [-6677182,8072903], [-28110314,-14074136,429898,809869], 0⟩]
def part38 : List Node := [
  ⟨21940647, 13346521, [16455485], [-7154767,5813779], [-28396411,-14053931,331187,573260], 0⟩]
def part39 : List Node := [
  ⟨23453017, 14652632, [17589762], [-7610551,3620494], [-28624530,-13911935,232457,324542], 0⟩]
def part40 : List Node := [
  ⟨25000000, 15995118, [18750000], [-8042777,1498186], [-28792275,-13644554,134231,64857], 0⟩]
def part41 : List Node := [
  ⟨26579578, 17366132, [19934683], [-8449726,-548356], [-28897410,-13248539,37069,-204545], 0⟩]
def part42 : List Node := [
  ⟨28189692, 18757142, [21142269], [-8829742,-2514695], [-28937852,-12720986,-58437,-482315], 0⟩]
def part43 : List Node := [
  ⟨29828242, 20158962, [22371181], [-9181204,-4396739], [-28911679,-12059342,-151655,-767002], 0⟩]
def part44 : List Node := [
  ⟨31493092, 21561787, [23619819], [-9502546,-6190744], [-28817119,-11261403,-241918,-1057056], 0⟩]
def part45 : List Node := [
  ⟨33182072, 22955228, [24886554], [-9792238,-7893311], [-28652561,-10325318,-328514,-1350835], 0⟩]
def part46 : List Node := [
  ⟨34892979, 24328351, [26169734], [-10048797,-9501381], [-28416545,-9249595,-410691,-1646606], 0⟩]
def part47 : List Node := [
  ⟨36623583, 25669716, [27467687], [-10270781,-11012239], [-28107772,-8033101,-487649,-1942549], 0⟩]
def part48 : List Node := [
  ⟨38371627, 26967414, [28778720], [-10456784,-12423512], [-27725094,-6675069,-558540,-2236761], 0⟩]
def part49 : List Node := [
  ⟨40000000, 28116751, [30000000], [-10595460,-13636994], [-27305047,-5294396,-617861,-2505304], 0⟩]
def part50 : List Node := [
  ⟨40134833, 28209108, [30101124], [-10605442,-13733169], [-27267527,-5175105,-622465,-2527263], 0⟩]
def part51 : List Node := [
  ⟨41910900, 29382067, [31433175], [-10715428,-14939517], [-26734239,-3533190,-678473,-2812005], 0⟩]
def part52 : List Node := [
  ⟨43697514, 30473201, [32773135], [-10785449,-16041208], [-26124561,-1749687,-725548,-3088872], 0⟩]
def part53 : List Node := [
  ⟨45492346, 31469091, [34119259], [-10814253,-17037231], [-25437983,174653,-762621,-3355695], 0⟩]
def part54 : List Node := [
  ⟨47293055, 32356012, [35469791], [-10800620,-17926917], [-24674157,2238680,-788550,-3610252], 0⟩]
def part55 : List Node := [
  ⟨49097293, 33039894, [36394616], [-10427803,-18675616], [-23933173,4229125,-663249,-3672891], 0⟩]
def part56 : List Node := [
  ⟨50902707, 33472151, [36394616], [-9424770,-19262783], [-23304838,5817270,-277003,-3332627], 0⟩]
def part57 : List Node := [
  ⟨52706945, 33841352, [36347164], [-8489927,-19769771], [-22569177,7389846,57625,-2951147], 0⟩]
def part58 : List Node := [
  ⟨54507654, 34144825, [36252323], [-7626408,-20198262], [-21725241,8939956,339215,-2528819], 0⟩]
def part59 : List Node := [
  ⟨55000000, 34216153, [36218089], [-7402667,-20302192], [-21475075,9359744,406943,-2406086], 0⟩]
def part60 : List Node := [
  ⟨56302486, 34380077, [36110215], [-6836840,-20550183], [-20772391,10460664,566669,-2066334], 0⟩]
def part61 : List Node := [
  ⟨58089100, 34544818, [35921027], [-6123326,-20827705], [-19710303,11945021,739238,-1564722], 0⟩]
def part62 : List Node := [
  ⟨59865167, 34636974, [35685005], [-5487427,-21033235], [-18538978,13386088,856533,-1025366], 0⟩]
def part63 : List Node := [
  ⟨60000000, 34640967, [35665109], [-5442188,-21046017], [-18445255,13493922,863202,-982768], 0⟩]
def part64 : List Node := [
  ⟨61565000, 34657353, [34780093], [-4641005,-21156324], [-17405472,14260121,1009724,-294131], 0⟩]
def part65 : List Node := [
  ⟨61628373, 34657353, [34667675], [-4573152,-21158757], [-17373039,14234023,1025293,-245817], 0⟩]
def part66 : List Node := [
  ⟨62000000, 34657353, [33998589], [-4173930,-21172245], [-17180240,14070951,1113537,32671], 0⟩]
def part67 : List Node := [
  ⟨62838830, 34657353, [32421991], [-3261157,-21197968], [-16729279,13636548,1293629,627956], 0⟩]
def part68 : List Node := [
  ⟨62838840, 34657353, [32421972], [-3261147,-21197968], [-16729273,13636543,1293631,627963], 0⟩]
def part69 : List Node := [
  ⟨62838841, 34657353, [32421970], [-3261146,-21197968], [-16729272,13636542,1293631,627964], 0⟩]
def part70 : List Node := [
  ⟨63376417, 34657353, [31358154], [-2663845,-21211211], [-16429464,13306117,1395261,981754], 0⟩]
def part71 : List Node := [
  ⟨64000000, 34657353, [30064997], [-1953631,-21223643], [-16072107,12867029,1499886,1360410], 0⟩]
def part72 : List Node := [
  ⟨65107021, 34657353, [27585864], [-625664,-21238761], [-15416524,11921269,1651679,1930519], 0⟩]
def part73 : List Node := [
  ⟨66817928, 34657353, [23135872], [1723199,-21248215], [-14376333,9937322,1809806,2449924], 0⟩]
def part74 : List Node := [
  ⟨67000000, 34657353, [22603187], [2006787,-21248483], [-14266366,9679321,1822198,2469444], 0⟩]
def part75 : List Node := [
  ⟨67500000, 34657353, [21063098], [2834823,-21248719], [-13968609,8912806,1853344,2475305], 0⟩]
def part76 : List Node := [
  ⟨68506908, 34657353, [17513071], [4812995,-21247745], [-13408334,7048157,1912871,2205953], 0⟩]
def part77 : List Node := [
  ⟨68888100, 34657353, [15947845], [5727651,-21247144], [-13222987,6192165,1940755,1963620], 0⟩]
def part78 : List Node := [
  ⟨68888110, 34657353, [15947802], [5727677,-21247144], [-13222982,6192142,1940755,1963613], 0⟩]
def part79 : List Node := [
  ⟨68888111, 34657353, [15947798], [5727679,-21247144], [-13222981,6192139,1940756,1963612], 0⟩]
def part80 : List Node := [
  ⟨69000000, 34657353, [15456522], [6021307,-21246957], [-13173169,5920167,1950430,1872140], 0⟩]
def part81 : List Node := [
  ⟨69090774, 34657353, [15045565], [6269515,-21246801], [-13134658,5691600,1958973,1789996], 0⟩]
def part82 : List Node := [
  ⟨70171758, 34657353, [8707954], [10455794,-21242708], [-12932555,2094161,2178678,-116505], 0⟩]
def part83 : List Node := [
  ⟨71000000, 34655672, [0], [17452214,-21212174], [-13601772,-2706683,2788826,-4595106], 0⟩]
def part84 : List Node := [
  ⟨71810308, 34632787, [0], [16805362,-21232547], [-12437002,-2548373,2271843,-4457473], 0⟩]
def part85 : List Node := [
  ⟨72958666, 34552972, [0], [15871014,-21235712], [-10733540,-2323478,1529703,-4252520], 0⟩]
def part86 : List Node := [
  ⟨72958676, 34552971, [0], [15871006,-21235712], [-10733525,-2323476,1529697,-4252518], 0⟩]
def part87 : List Node := [
  ⟨72958677, 34552971, [0], [15871005,-21235712], [-10733523,-2323476,1529696,-4252518], 0⟩]
def part88 : List Node := [
  ⟨73420422, 34504661, [0], [15489657,-21228487], [-10030739,-2233017,1228434,-4166798], 0⟩]
def part89 : List Node := [
  ⟨75000000, 34265704, [0], [14161698,-21166903], [-7546784,-1924337,187294,-3859005], 0⟩]
def part90 : List Node := [
  ⟨76000000, 34052735, [0], [13303209,-21098397], [-5908354,-1730284,-478667,-3652349], 0⟩]
def part91 : List Node := [
  ⟨76546983, 33915033, [0], [12828147,-21051232], [-4989806,-1624860,-844563,-3535395], 0⟩]
def part92 : List Node := [
  ⟨78000000, 33472914, [0], [11548670,-20892595], [-2470277,-1348260,-1819718,-3211118], 0⟩]
def part93 : List Node := [
  ⟨78059353, 33452419, [0], [11495895,-20885084], [-2364842,-1337090,-1859592,-3197449], 0⟩]
def part94 : List Node := [
  ⟨79535140, 32878302, [0], [10172033,-20672232], [322690,-1063498,-2849706,-2846834], 0⟩]
def part95 : List Node := [
  ⟨80972418, 32193826, [0], [8863823,-20416596], [3066968,-806495,-3806247,-2485421], 0⟩]
def part96 : List Node := [
  ⟨81010864, 32173730, [0], [8828613,-20409101], [3142167,-799775,-3831649,-2475483], 0⟩]
def part97 : List Node := [
  ⟨81010874, 32173725, [0], [8828603,-20409099], [3142187,-799773,-3831656,-2475480], 0⟩]
def part98 : List Node := [
  ⟨81010875, 32173724, [0], [8828603,-20409099], [3142189,-799773,-3831656,-2475480], 0⟩]
def part99 : List Node := [
  ⟨82369314, 31400847, [0], [7578656,-20122232], [5861760,-568418,-4719977,-2115303], 0⟩]
def part100 : List Node := [
  ⟨83000000, 30998892, [0], [6995256,-19974437], [7167062,-465528,-5124620,-1942156], 0⟩]
def part101 : List Node := [
  ⟨83724007, 30501963, [0], [6324006,-19793310], [8700395,-351503,-5581067,-1738817], 0⟩]
def part102 : List Node := [
  ⟨85000000, 29528825, [0], [5139607,-19444144], [11497838,-162761,-6358508,-1368840], 0⟩]
def part103 : List Node := [
  ⟨85034730, 29500528, [0], [5107385,-19434104], [11575740,-157865,-6379093,-1358568], 0⟩]
def part104 : List Node := [
  ⟨86299775, 28400669, [0], [3936273,-19048971], [14480184,10529,-7103042,-977458], 0⟩]
def part105 : List Node := [
  ⟨87517491, 27207307, [0], [2818056,-18642328], [17405599,151884,-7741336,-598723], 0⟩]
def part106 : List Node := [
  ⟨88686292, 25926166, [0], [1759943,-18218639], [20343322,264609,-8281873,-225972], 0⟩]
def part107 : List Node := [
  ⟨89804653, 24563800, [0], [768874,-17782386], [23284108,347344,-8712088,136770], 0⟩]
def part108 : List Node := [
  ⟨90871117, 23127605, [0], [-148580,-17338051], [26218104,398994,-9019054,485010], 0⟩]
def part109 : List Node := [
  ⟨91000000, 22944301, [0], [-257183,-17282469], [26581861,403199,-9047952,527047], 0⟩]
def part110 : List Node := [
  ⟨91884292, 21625844, [0], [-986336,-16890090], [29134789,418760,-9189623,813739], 0⟩]
def part111 : List Node := [
  ⟨92100723, 21286255, [0], [-1160041,-16791115], [29775465,418774,-9207587,883160], 0⟩]
def part112 : List Node := [
  ⟨92100733, 21286240, [0], [-1160049,-16791111], [29775495,418774,-9207587,883163], 0⟩]
def part113 : List Node := [
  ⟨92100734, 21286238, [0], [-1160050,-16791110], [29775498,418774,-9207588,883163], 0⟩]
def part114 : List Node := [
  ⟨92842859, 20067669, [0], [-1738928,-16442907], [32022946,406183,-9210623,1117379], 0⟩]
def part115 : List Node := [
  ⟨93745566, 18463159, [0], [-2401653,-16000831], [34870584,361180,-9069136,1389735], 0⟩]
def part116 : List Node := [
  ⟨94591238, 16823349, [0], [-2970737,-15568086], [37664895,284091,-8752860,1623968], 0⟩]
def part117 : List Node := [
  ⟨95000000, 15977740, [0], [-3223877,-15352417], [39064349,232693,-8520729,1726308], 0⟩]
def part118 : List Node := [
  ⟨95378771, 15160292, [0], [-3443510,-15148768], [40392164,175733,-8250613,1812585], 0⟩]
def part119 : List Node := [
  ⟨96107139, 13487120, [0], [-3818612,-14746813], [43037693,37457,-7552991,1947479], 0⟩]
def part120 : List Node := [
  ⟨96775392, 11818142, [0], [-4096211,-14365974], [45585696,-128777,-6653253,2020047], 0⟩]
def part121 : List Node := [
  ⟨97382659, 10168967, [0], [-4278247,-14009791], [48019175,-320318,-5548497,2021419], 0⟩]
def part122 : List Node := [
  ⟨97928147, 8556687, [0], [-4368707,-13681566], [50319760,-533712,-4241234,1942876], 0⟩]
def part123 : List Node := [
  ⟨98411147, 7000122, [0], [-4373932,-13384337], [52467527,-764568,-2741491,1776549], 0⟩]
def part124 : List Node := [
  ⟨98831028, 5520212, [0], [-4302973,-13120855], [54440703,-1007370,-1069730,1516570], 0⟩]
def part125 : List Node := [
  ⟨99187242, 4140582, [0], [-4168026,-12893562], [56215300,-1255217,739104,1160936], 0⟩]
def part126 : List Node := [
  ⟨99479326, 2888469, [0], [-3984995,-12704567], [57764536,-1499449,2629673,714569], 0⟩]
def part127 : List Node := [
  ⟨99706898, 1796356, [0], [-3774327,-12555638], [59057851,-1729035,4517036,194538], 0⟩]
def part128 : List Node := [
  ⟨99869662, 905121, [0], [-3562476,-12448179], [60059084,-1929479,6270761,-360373], 0⟩]
def part129 : List Node := [
  ⟨99967405, 271643, [0], [-3385299,-12383230], [60722100,-2080363,7681086,-868987], 0⟩]
def part130 : List Node := [
  ⟨99978000, 192002, [0], [-3361078,-12376166], [60800164,-2099854,7871787,-943691], 0⟩]
def part131 : List Node := [
  ⟨99987000, 120298, [0], [-3338844,-12370161], [60868526,-2117460,8046652,-1014007], 0⟩]
def part132 : List Node := [
  ⟨99992000, 77913, [0], [-3325522,-12366823], [60907708,-2127860,8151412,-1057173], 0⟩]
def part133 : List Node := [
  ⟨99996000, 41727, [0], [-3314073,-12364150], [60940032,-2136685,8241470,-1095105], 0⟩]
def part134 : List Node := [
  ⟨99998000, 22247, [0], [-3307919,-12362813], [60956728,-2141373,8289928,-1115952], 0⟩]
def part135 : List Node := [
  ⟨99999000, 11813, [0], [-3304653,-12362144], [60965309,-2143839,8315664,-1127208], 0⟩]
def part136 : List Node := [
  ⟨99999500, 6250, [0], [-3302939,-12361809], [60969702,-2145124,8329189,-1133200], 0⟩]
def part137 : List Node := [
  ⟨99999900, 1406, [0], [-3301490,-12361542], [60973312,-2146202,8340633,-1138342], 0⟩]
def part138 : List Node := [
  ⟨99999990, 158, [0], [-3301139,-12361481], [60974154,-2146461,8343404,-1139608], 0⟩]
def part139 : List Node := [
  ⟨99999999, 12, [0], [-3301102,-12361475], [60974241,-2146488,8343699,-1139745], 0⟩]
def part140 : List Node := [
  ⟨100000000, -6, [0], [-3301098,-12361475], [60974251,-2146491,8343734,-1139761], 0⟩]
def bank : Kernel := ⟨part00 ++ part01 ++ part02 ++ part03 ++ part04 ++ part05 ++ part06 ++ part07 ++ part08 ++ part09 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15 ++ part16 ++ part17 ++ part18 ++ part19 ++ part20 ++ part21 ++ part22 ++ part23 ++ part24 ++ part25 ++ part26 ++ part27 ++ part28 ++ part29 ++ part30 ++ part31 ++ part32 ++ part33 ++ part34 ++ part35 ++ part36 ++ part37 ++ part38 ++ part39 ++ part40 ++ part41 ++ part42 ++ part43 ++ part44 ++ part45 ++ part46 ++ part47 ++ part48 ++ part49 ++ part50 ++ part51 ++ part52 ++ part53 ++ part54 ++ part55 ++ part56 ++ part57 ++ part58 ++ part59 ++ part60 ++ part61 ++ part62 ++ part63 ++ part64 ++ part65 ++ part66 ++ part67 ++ part68 ++ part69 ++ part70 ++ part71 ++ part72 ++ part73 ++ part74 ++ part75 ++ part76 ++ part77 ++ part78 ++ part79 ++ part80 ++ part81 ++ part82 ++ part83 ++ part84 ++ part85 ++ part86 ++ part87 ++ part88 ++ part89 ++ part90 ++ part91 ++ part92 ++ part93 ++ part94 ++ part95 ++ part96 ++ part97 ++ part98 ++ part99 ++ part100 ++ part101 ++ part102 ++ part103 ++ part104 ++ part105 ++ part106 ++ part107 ++ part108 ++ part109 ++ part110 ++ part111 ++ part112 ++ part113 ++ part114 ++ part115 ++ part116 ++ part117 ++ part118 ++ part119 ++ part120 ++ part121 ++ part122 ++ part123 ++ part124 ++ part125 ++ part126 ++ part127 ++ part128 ++ part129 ++ part130 ++ part131 ++ part132 ++ part133 ++ part134 ++ part135 ++ part136 ++ part137 ++ part138 ++ part139 ++ part140, (1/10000000000000000), (53/100), false⟩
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
end Frankl.Grid.Spectral03
#print axioms Frankl.Grid.Spectral03.accepted
