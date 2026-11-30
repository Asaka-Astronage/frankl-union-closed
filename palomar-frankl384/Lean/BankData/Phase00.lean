module

public import BankData.Grid

@[expose] public section

namespace Frankl.Grid.Phase00
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def part00 : List Node := [
  ⟨0, 0, [0], [], [], 0⟩]
def part01 : List Node := [
  ⟨1, 0, [99999999], [], [], 0⟩]
def part02 : List Node := [
  ⟨10, 0, [999999900], [], [], 70000000⟩]
def part03 : List Node := [
  ⟨100, 0, [9999990000], [], [], 649923072⟩]
def part04 : List Node := [
  ⟨500, 0, [49999750000], [], [], 3058905032⟩]
def part05 : List Node := [
  ⟨1000, 0, [99999000000], [], [], 5945822062⟩]
def part06 : List Node := [
  ⟨2000, 0, [199996000000], [], [], 11537413054⟩]
def part07 : List Node := [
  ⟨4000, 0, [399984000000], [], [], 22343829125⟩]
def part08 : List Node := [
  ⟨8000, 0, [799936000000], [], [], 43175953955⟩]
def part09 : List Node := [
  ⟨13000, 0, [1299831000000], [], [], 68387363598⟩]
def part10 : List Node := [
  ⟨22000, 0, [2199516000000], [], [], 112388676030⟩]
def part11 : List Node := [
  ⟨32595, 0, [3258437565975], [], [], 162712135072⟩]
def part12 : List Node := [
  ⟨130338, 0, [13016812005756], [], [], 593852267824⟩]
def part13 : List Node := [
  ⟨293102, 0, [29224291217596], [], [], 1254452613413⟩]
def part14 : List Node := [
  ⟨520674, 0, [51796298585724], [], [], 2120005117753⟩]
def part15 : List Node := [
  ⟨812758, 0, [80615224433436], [], [], 3171159023653⟩]
def part16 : List Node := [
  ⟨1168972, 0, [115530704463216], [], [], 4391291801121⟩]
def part17 : List Node := [
  ⟨1588853, 0, [156360846144391], [], [], 5765490230839⟩]
def part18 : List Node := [
  ⟨2071853, 0, [202892725146391], [], [], 7279999238468⟩]
def part19 : List Node := [
  ⟨2617341, 0, [254883626089719], [], [], 8921920137924⟩]
def part20 : List Node := [
  ⟨3224608, 0, [312062703246336], [], [], 10679035405775⟩]
def part21 : List Node := [
  ⟨3892861, 0, [374131733234679], [], [], 12539668947037⟩]
def part22 : List Node := [
  ⟨4621229, 0, [440767142529559], [], [], 14492624067521⟩]
def part23 : List Node := [
  ⟨5408762, 0, [511621493627356], [], [], 16527127087222⟩]
def part24 : List Node := [
  ⟨6254434, 0, [586325455339644], [], [], 18632799458908⟩]
def part25 : List Node := [
  ⟨7157141, 0, [664489432706119], [], [], 20799628806841⟩]
def part26 : List Node := [
  ⟨8115708, 0, [745706083658736], [], [], 23017970035404⟩]
def part27 : List Node := [
  ⟨9128883, 0, [829551795172311], [], [], 25278520388944⟩]
def part28 : List Node := [
  ⟨10000000, 0, [900000000000000], [], [], 27158420721615⟩]
def part29 : List Node := [
  ⟨10195347, 0, [915589599549591], [], [], 27572335445975⟩]
def part30 : List Node := [
  ⟨11313708, 0, [1003370811290736], [], [], 29890810649866⟩]
def part31 : List Node := [
  ⟨12482509, 0, [1092437869064919], [], [], 32225695024428⟩]
def part32 : List Node := [
  ⟨13700225, 0, [1182326334949375], [], [], 34569081721658⟩]
def part33 : List Node := [
  ⟨14965270, 0, [1272567693827100], [], [], 36913418755689⟩]
def part34 : List Node := [
  ⟨16275993, 0, [1362691351863951], [], [], 39251497789883⟩]
def part35 : List Node := [
  ⟨17630686, 0, [1452227511169404], [], [], 41576464723797⟩]
def part36 : List Node := [
  ⟨19027582, 0, [1540709323233276], [], [], 43881810572801⟩]
def part37 : List Node := [
  ⟨20464860, 0, [1627675505180400], [], [], 46161373552127⟩]
def part38 : List Node := [
  ⟨21940647, 0, [1712672709221391], [], [], 48409334143959⟩]
def part39 : List Node := [
  ⟨23453017, 0, [1795257693597711], [], [], 50620204429072⟩]
def part40 : List Node := [
  ⟨25000000, 0, [1875000000000000], [], [], 52788830716386⟩]
def part41 : List Node := [
  ⟨26579578, 0, [1951483833341916], [], [], 54910375072641⟩]
def part42 : List Node := [
  ⟨28189692, 0, [2024310464945136], [], [], 56980311296700⟩]
def part43 : List Node := [
  ⟨29828242, 0, [2093100179189436], [], [], 58994409297678⟩]
def part44 : List Node := [
  ⟨31493092, 0, [2157494356279536], [], [], 60948724497333⟩]
def part45 : List Node := [
  ⟨33182072, 0, [2217157297786816], [], [], 62839581669402⟩]
def part46 : List Node := [
  ⟨34892979, 0, [2271777916505559], [], [], 64663556574470⟩]
def part47 : List Node := [
  ⟨36623583, 0, [2321071468242111], [], [], 66417461808428⟩]
def part48 : List Node := [
  ⟨38371627, 0, [2364780941372871], [], [], 68098324902244⟩]
def part49 : List Node := [
  ⟨40000000, 0, [2400000000000000], [], [], 69583799846838⟩]
def part50 : List Node := [
  ⟨40134833, 0, [2402678480062111], [], [], 69703371660026⟩]
def part51 : List Node := [
  ⟨41910900, 0, [2434566461190000], [], [], 71230001098310⟩]
def part52 : List Node := [
  ⟨43697514, 0, [2460278670219804], [], [], 72675770722523⟩]
def part53 : List Node := [
  ⟨45492346, 0, [2479681055416284], [], [], 74038370518786⟩]
def part54 : List Node := [
  ⟨47293055, 0, [2492672448766975], [], [], 75315601746435⟩]
def part55 : List Node := [
  ⟨49097293, 0, [2499185120072151], [], [], 76505357107741⟩]
def part56 : List Node := [
  ⟨50902707, 0, [2499185120072151], [], [], 77605598917942⟩]
def part57 : List Node := [
  ⟨52706945, 0, [2492672448766975], [], [], 78614340301422⟩]
def part58 : List Node := [
  ⟨54507654, 0, [2479681055416284], [], [], 79529622428470⟩]
def part59 : List Node := [
  ⟨55000000, 0, [2475000000000000], [], [], 79763782959322⟩]
def part60 : List Node := [
  ⟨56302486, 0, [2460278670219804], [], [], 80349497761943⟩]
def part61 : List Node := [
  ⟨58089100, 0, [2434566461190000], [], [], 81072012103386⟩]
def part62 : List Node := [
  ⟨59865167, 0, [2402678480062111], [], [], 81695189340801⟩]
def part63 : List Node := [
  ⟨60000000, 0, [2400000000000000], [], [], 81738543862185⟩]
def part64 : List Node := [
  ⟨61565000, 0, [2366250775000000], [], [], 82199973026960⟩]
def part65 : List Node := [
  ⟨61628373, 0, [2364780941372871], [], [], 82217016569351⟩]
def part66 : List Node := [
  ⟨62000000, 0, [2356000000000000], [], [], 82314351552918⟩]
def part67 : List Node := [
  ⟨62838830, 0, [2335164444231100], [], [], 82517490287095⟩]
def part68 : List Node := [
  ⟨62838840, 0, [2335164187454400], [], [], 82517492570578⟩]
def part69 : List Node := [
  ⟨62838841, 0, [2335164161776719], [], [], 82517492798926⟩]
def part70 : List Node := [
  ⟨63376417, 0, [2321071468242111], [], [], 82635429811001⟩]
def part71 : List Node := [
  ⟨64000000, 0, [2304000000000000], [], [], 82760040410031⟩]
def part72 : List Node := [
  ⟨65107021, 0, [2271777916505559], [], [], 82948305055936⟩]
def part73 : List Node := [
  ⟨66817928, 0, [2217157297786816], [], [], 83153447570569⟩]
def part74 : List Node := [
  ⟨67000000, 0, [2211000000000000], [], [], 83168945256545⟩]
def part75 : List Node := [
  ⟨67500000, 0, [2193750000000000], [], [], 83205067094386⟩]
def part76 : List Node := [
  ⟨68506908, 0, [2157494356279536], [], [], 83248585033957⟩]
def part77 : List Node := [
  ⟨68888100, 0, [2143239678390000], [], [], 83254628455413⟩]
def part78 : List Node := [
  ⟨68888110, 0, [2143239300627900], [], [], 83254628537469⟩]
def part79 : List Node := [
  ⟨68888111, 0, [2143239262851679], [], [], 83254628545674⟩]
def part80 : List Node := [
  ⟨69000000, 0, [2139000000000000], [], [], 83255293839903⟩]
def part81 : List Node := [
  ⟨69090774, 0, [2135542348080924], [], [], 83255461115769⟩]
def part82 : List Node := [
  ⟨70171758, 0, [2093100179189436], [], [], 83231361559041⟩]
def part83 : List Node := [
  ⟨71000000, 0, [2059000000000000], [], [], 83179407352947⟩]
def part84 : List Node := [
  ⟨71810308, 0, [2024310464945136], [], [], 83099333915920⟩]
def part85 : List Node := [
  ⟨72958666, 0, [1972899655500444], [], [], 82934153405805⟩]
def part86 : List Node := [
  ⟨72958676, 0, [1972899196327024], [], [], 82934151695096⟩]
def part87 : List Node := [
  ⟨72958677, 0, [1972899150409671], [], [], 82934151524025⟩]
def part88 : List Node := [
  ⟨73420422, 0, [1951483833341916], [], [], 82849968969743⟩]
def part89 : List Node := [
  ⟨75000000, 0, [1875000000000000], [], [], 82480643041504⟩]
def part90 : List Node := [
  ⟨76000000, 0, [1824000000000000], [], [], 82178071019000⟩]
def part91 : List Node := [
  ⟨76546983, 0, [1795257693597711], [], [], 81988641781346⟩]
def part92 : List Node := [
  ⟨78000000, 0, [1716000000000000], [], [], 81398101947591⟩]
def part93 : List Node := [
  ⟨78059353, 0, [1712672709221391], [], [], 81371162027685⟩]
def part94 : List Node := [
  ⟨79535140, 0, [1627675505180400], [], [], 80625311799015⟩]
def part95 : List Node := [
  ⟨80972418, 0, [1540709323233276], [], [], 79748115021939⟩]
def part96 : List Node := [
  ⟨81010864, 0, [1538326313973504], [], [], 79722453339348⟩]
def part97 : List Node := [
  ⟨81010874, 0, [1538325693756124], [], [], 79722446649145⟩]
def part98 : List Node := [
  ⟨81010875, 0, [1538325631734375], [], [], 79722445980124⟩]
def part99 : List Node := [
  ⟨82369314, 0, [1452227511169404], [], [], 78736509946509⟩]
def part100 : List Node := [
  ⟨83000000, 0, [1411000000000000], [], [], 78223338533541⟩]
def part101 : List Node := [
  ⟨83724007, 0, [1362691351863951], [], [], 77587351210008⟩]
def part102 : List Node := [
  ⟨85000000, 0, [1275000000000000], [], [], 76334045035146⟩]
def part103 : List Node := [
  ⟨85034730, 0, [1272567693827100], [], [], 76297409496651⟩]
def part104 : List Node := [
  ⟨86299775, 0, [1182326334949375], [], [], 74863365477612⟩]
def part105 : List Node := [
  ⟨87517491, 0, [1092437869064919], [], [], 73281807351426⟩]
def part106 : List Node := [
  ⟨88686292, 0, [1003370811290736], [], [], 71549212251807⟩]
def part107 : List Node := [
  ⟨89804653, 0, [915589599549591], [], [], 69661936151461⟩]
def part108 : List Node := [
  ⟨90871117, 0, [829551795172311], [], [], 67616180730317⟩]
def part109 : List Node := [
  ⟨91000000, 0, [819000000000000], [], [], 67350588652972⟩]
def part110 : List Node := [
  ⟨91884292, 0, [745706083658736], [], [], 65407965567928⟩]
def part111 : List Node := [
  ⟨92100723, 0, [727529122877271], [], [], 64897991326536⟩]
def part112 : List Node := [
  ⟨92100733, 0, [727528280862711], [], [], 64897967427558⟩]
def part113 : List Node := [
  ⟨92100734, 0, [727528196661244], [], [], 64897965037658⟩]
def part114 : List Node := [
  ⟨92842859, 0, [664489432706119], [], [], 63033065359860⟩]
def part115 : List Node := [
  ⟨93745566, 0, [586325455339644], [], [], 60486958773207⟩]
def part116 : List Node := [
  ⟨94591238, 0, [511621493627356], [], [], 57764714310707⟩]
def part117 : List Node := [
  ⟨95000000, 0, [475000000000000], [], [], 56307595805620⟩]
def part118 : List Node := [
  ⟨95378771, 0, [440767142529559], [], [], 54860884106410⟩]
def part119 : List Node := [
  ⟨96107139, 0, [374131733234679], [], [], 51769313069049⟩]
def part120 : List Node := [
  ⟨96775392, 0, [312062703246336], [], [], 48482908464678⟩]
def part121 : List Node := [
  ⟨97382659, 0, [254883626089719], [], [], 44993291299691⟩]
def part122 : List Node := [
  ⟨97928147, 0, [202892725146391], [], [], 41290313469137⟩]
def part123 : List Node := [
  ⟨98411147, 0, [156360846144391], [], [], 37361280398971⟩]
def part124 : List Node := [
  ⟨98831028, 0, [115530704463216], [], [], 33189832704023⟩]
def part125 : List Node := [
  ⟨99187242, 0, [80615224433436], [], [], 28753989410518⟩]
def part126 : List Node := [
  ⟨99479326, 0, [51796298585724], [], [], 24022653604500⟩]
def part127 : List Node := [
  ⟨99706898, 0, [29224291217596], [], [], 18948739543423⟩]
def part128 : List Node := [
  ⟨99869662, 0, [13016812005756], [], [], 13452714967206⟩]
def part129 : List Node := [
  ⟨99967405, 0, [3258437565975], [], [], 7370625283122⟩]
def part130 : List Node := [
  ⟨99978000, 0, [2199516000000], [], [], 6196763053522⟩]
def part131 : List Node := [
  ⟨99987000, 0, [1299831000000], [], [], 4905112597443⟩]
def part132 : List Node := [
  ⟨99992000, 0, [799936000000], [], [], 3947603536590⟩]
def part133 : List Node := [
  ⟨99996000, 0, [399984000000], [], [], 2889036043163⟩]
def part134 : List Node := [
  ⟨99998000, 0, [199996000000], [], [], 2109640685353⟩]
def part135 : List Node := [
  ⟨99999000, 0, [99999000000], [], [], 1537510150958⟩]
def part136 : List Node := [
  ⟨99999500, 0, [49999750000], [], [], 1118609734894⟩]
def part137 : List Node := [
  ⟨99999900, 0, [9999990000], [], [], 531457478167⟩]
def part138 : List Node := [
  ⟨99999990, 0, [999999900], [], [], 181245398286⟩]
def part139 : List Node := [
  ⟨99999999, 0, [99999999], [], [], 61200544115⟩]
def part140 : List Node := [
  ⟨100000000, 0, [0], [], [], 0⟩]
def bank : Kernel := ⟨part00 ++ part01 ++ part02 ++ part03 ++ part04 ++ part05 ++ part06 ++ part07 ++ part08 ++ part09 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15 ++ part16 ++ part17 ++ part18 ++ part19 ++ part20 ++ part21 ++ part22 ++ part23 ++ part24 ++ part25 ++ part26 ++ part27 ++ part28 ++ part29 ++ part30 ++ part31 ++ part32 ++ part33 ++ part34 ++ part35 ++ part36 ++ part37 ++ part38 ++ part39 ++ part40 ++ part41 ++ part42 ++ part43 ++ part44 ++ part45 ++ part46 ++ part47 ++ part48 ++ part49 ++ part50 ++ part51 ++ part52 ++ part53 ++ part54 ++ part55 ++ part56 ++ part57 ++ part58 ++ part59 ++ part60 ++ part61 ++ part62 ++ part63 ++ part64 ++ part65 ++ part66 ++ part67 ++ part68 ++ part69 ++ part70 ++ part71 ++ part72 ++ part73 ++ part74 ++ part75 ++ part76 ++ part77 ++ part78 ++ part79 ++ part80 ++ part81 ++ part82 ++ part83 ++ part84 ++ part85 ++ part86 ++ part87 ++ part88 ++ part89 ++ part90 ++ part91 ++ part92 ++ part93 ++ part94 ++ part95 ++ part96 ++ part97 ++ part98 ++ part99 ++ part100 ++ part101 ++ part102 ++ part103 ++ part104 ++ part105 ++ part106 ++ part107 ++ part108 ++ part109 ++ part110 ++ part111 ++ part112 ++ part113 ++ part114 ++ part115 ++ part116 ++ part117 ++ part118 ++ part119 ++ part120 ++ part121 ++ part122 ++ part123 ++ part124 ++ part125 ++ part126 ++ part127 ++ part128 ++ part129 ++ part130 ++ part131 ++ part132 ++ part133 ++ part134 ++ part135 ++ part136 ++ part137 ++ part138 ++ part139 ++ part140, (49657477/10000000000000000000000000000000000000000), (1/1), true⟩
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
end Frankl.Grid.Phase00
#print axioms Frankl.Grid.Phase00.accepted
