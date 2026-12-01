module

public import Clock0905.TailData.Sign1Part00
public import Clock0905.TailData.Sign1Part01
public import Clock0905.TailData.Sign1Part02
public import Clock0905.TailData.Sign1Part03
public import Clock0905.TailData.Sign1Part04
public import Clock0905.TailData.Sign1Part05
public import Clock0905.TailData.Sign1Part06
public import Clock0905.TailData.Sign1Part07
public import Clock0905.TailData.Sign1Part08
public import Clock0905.TailData.Sign1Part09
public import Clock0905.TailData.Sign1Part10
public import Clock0905.TailData.Sign1Part11
public import Clock0905.TailData.Sign1Part12
public import Clock0905.TailData.Sign1Part13
public import Clock0905.TailData.Sign1Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign1Rows : Vector (Subtype (fun i : Fin 233 => signRow sign1 i = true)) 233 := #v[⟨0,sign1Row0⟩,⟨1,sign1Row1⟩,⟨2,sign1Row2⟩,⟨3,sign1Row3⟩,⟨4,sign1Row4⟩,⟨5,sign1Row5⟩,⟨6,sign1Row6⟩,⟨7,sign1Row7⟩,⟨8,sign1Row8⟩,⟨9,sign1Row9⟩,⟨10,sign1Row10⟩,⟨11,sign1Row11⟩,⟨12,sign1Row12⟩,⟨13,sign1Row13⟩,⟨14,sign1Row14⟩,⟨15,sign1Row15⟩,⟨16,sign1Row16⟩,⟨17,sign1Row17⟩,⟨18,sign1Row18⟩,⟨19,sign1Row19⟩,⟨20,sign1Row20⟩,⟨21,sign1Row21⟩,⟨22,sign1Row22⟩,⟨23,sign1Row23⟩,⟨24,sign1Row24⟩,⟨25,sign1Row25⟩,⟨26,sign1Row26⟩,⟨27,sign1Row27⟩,⟨28,sign1Row28⟩,⟨29,sign1Row29⟩,⟨30,sign1Row30⟩,⟨31,sign1Row31⟩,⟨32,sign1Row32⟩,⟨33,sign1Row33⟩,⟨34,sign1Row34⟩,⟨35,sign1Row35⟩,⟨36,sign1Row36⟩,⟨37,sign1Row37⟩,⟨38,sign1Row38⟩,⟨39,sign1Row39⟩,⟨40,sign1Row40⟩,⟨41,sign1Row41⟩,⟨42,sign1Row42⟩,⟨43,sign1Row43⟩,⟨44,sign1Row44⟩,⟨45,sign1Row45⟩,⟨46,sign1Row46⟩,⟨47,sign1Row47⟩,⟨48,sign1Row48⟩,⟨49,sign1Row49⟩,⟨50,sign1Row50⟩,⟨51,sign1Row51⟩,⟨52,sign1Row52⟩,⟨53,sign1Row53⟩,⟨54,sign1Row54⟩,⟨55,sign1Row55⟩,⟨56,sign1Row56⟩,⟨57,sign1Row57⟩,⟨58,sign1Row58⟩,⟨59,sign1Row59⟩,⟨60,sign1Row60⟩,⟨61,sign1Row61⟩,⟨62,sign1Row62⟩,⟨63,sign1Row63⟩,⟨64,sign1Row64⟩,⟨65,sign1Row65⟩,⟨66,sign1Row66⟩,⟨67,sign1Row67⟩,⟨68,sign1Row68⟩,⟨69,sign1Row69⟩,⟨70,sign1Row70⟩,⟨71,sign1Row71⟩,⟨72,sign1Row72⟩,⟨73,sign1Row73⟩,⟨74,sign1Row74⟩,⟨75,sign1Row75⟩,⟨76,sign1Row76⟩,⟨77,sign1Row77⟩,⟨78,sign1Row78⟩,⟨79,sign1Row79⟩,⟨80,sign1Row80⟩,⟨81,sign1Row81⟩,⟨82,sign1Row82⟩,⟨83,sign1Row83⟩,⟨84,sign1Row84⟩,⟨85,sign1Row85⟩,⟨86,sign1Row86⟩,⟨87,sign1Row87⟩,⟨88,sign1Row88⟩,⟨89,sign1Row89⟩,⟨90,sign1Row90⟩,⟨91,sign1Row91⟩,⟨92,sign1Row92⟩,⟨93,sign1Row93⟩,⟨94,sign1Row94⟩,⟨95,sign1Row95⟩,⟨96,sign1Row96⟩,⟨97,sign1Row97⟩,⟨98,sign1Row98⟩,⟨99,sign1Row99⟩,⟨100,sign1Row100⟩,⟨101,sign1Row101⟩,⟨102,sign1Row102⟩,⟨103,sign1Row103⟩,⟨104,sign1Row104⟩,⟨105,sign1Row105⟩,⟨106,sign1Row106⟩,⟨107,sign1Row107⟩,⟨108,sign1Row108⟩,⟨109,sign1Row109⟩,⟨110,sign1Row110⟩,⟨111,sign1Row111⟩,⟨112,sign1Row112⟩,⟨113,sign1Row113⟩,⟨114,sign1Row114⟩,⟨115,sign1Row115⟩,⟨116,sign1Row116⟩,⟨117,sign1Row117⟩,⟨118,sign1Row118⟩,⟨119,sign1Row119⟩,⟨120,sign1Row120⟩,⟨121,sign1Row121⟩,⟨122,sign1Row122⟩,⟨123,sign1Row123⟩,⟨124,sign1Row124⟩,⟨125,sign1Row125⟩,⟨126,sign1Row126⟩,⟨127,sign1Row127⟩,⟨128,sign1Row128⟩,⟨129,sign1Row129⟩,⟨130,sign1Row130⟩,⟨131,sign1Row131⟩,⟨132,sign1Row132⟩,⟨133,sign1Row133⟩,⟨134,sign1Row134⟩,⟨135,sign1Row135⟩,⟨136,sign1Row136⟩,⟨137,sign1Row137⟩,⟨138,sign1Row138⟩,⟨139,sign1Row139⟩,⟨140,sign1Row140⟩,⟨141,sign1Row141⟩,⟨142,sign1Row142⟩,⟨143,sign1Row143⟩,⟨144,sign1Row144⟩,⟨145,sign1Row145⟩,⟨146,sign1Row146⟩,⟨147,sign1Row147⟩,⟨148,sign1Row148⟩,⟨149,sign1Row149⟩,⟨150,sign1Row150⟩,⟨151,sign1Row151⟩,⟨152,sign1Row152⟩,⟨153,sign1Row153⟩,⟨154,sign1Row154⟩,⟨155,sign1Row155⟩,⟨156,sign1Row156⟩,⟨157,sign1Row157⟩,⟨158,sign1Row158⟩,⟨159,sign1Row159⟩,⟨160,sign1Row160⟩,⟨161,sign1Row161⟩,⟨162,sign1Row162⟩,⟨163,sign1Row163⟩,⟨164,sign1Row164⟩,⟨165,sign1Row165⟩,⟨166,sign1Row166⟩,⟨167,sign1Row167⟩,⟨168,sign1Row168⟩,⟨169,sign1Row169⟩,⟨170,sign1Row170⟩,⟨171,sign1Row171⟩,⟨172,sign1Row172⟩,⟨173,sign1Row173⟩,⟨174,sign1Row174⟩,⟨175,sign1Row175⟩,⟨176,sign1Row176⟩,⟨177,sign1Row177⟩,⟨178,sign1Row178⟩,⟨179,sign1Row179⟩,⟨180,sign1Row180⟩,⟨181,sign1Row181⟩,⟨182,sign1Row182⟩,⟨183,sign1Row183⟩,⟨184,sign1Row184⟩,⟨185,sign1Row185⟩,⟨186,sign1Row186⟩,⟨187,sign1Row187⟩,⟨188,sign1Row188⟩,⟨189,sign1Row189⟩,⟨190,sign1Row190⟩,⟨191,sign1Row191⟩,⟨192,sign1Row192⟩,⟨193,sign1Row193⟩,⟨194,sign1Row194⟩,⟨195,sign1Row195⟩,⟨196,sign1Row196⟩,⟨197,sign1Row197⟩,⟨198,sign1Row198⟩,⟨199,sign1Row199⟩,⟨200,sign1Row200⟩,⟨201,sign1Row201⟩,⟨202,sign1Row202⟩,⟨203,sign1Row203⟩,⟨204,sign1Row204⟩,⟨205,sign1Row205⟩,⟨206,sign1Row206⟩,⟨207,sign1Row207⟩,⟨208,sign1Row208⟩,⟨209,sign1Row209⟩,⟨210,sign1Row210⟩,⟨211,sign1Row211⟩,⟨212,sign1Row212⟩,⟨213,sign1Row213⟩,⟨214,sign1Row214⟩,⟨215,sign1Row215⟩,⟨216,sign1Row216⟩,⟨217,sign1Row217⟩,⟨218,sign1Row218⟩,⟨219,sign1Row219⟩,⟨220,sign1Row220⟩,⟨221,sign1Row221⟩,⟨222,sign1Row222⟩,⟨223,sign1Row223⟩,⟨224,sign1Row224⟩,⟨225,sign1Row225⟩,⟨226,sign1Row226⟩,⟨227,sign1Row227⟩,⟨228,sign1Row228⟩,⟨229,sign1Row229⟩,⟨230,sign1Row230⟩,⟨231,sign1Row231⟩,⟨232,sign1Row232⟩]
theorem sign1Valid (i : Fin 233) : signRow sign1 i = true := by
  have ok : ∀ j : Fin 233, (sign1Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign1Rows[i].property

end Frankl.Clock0905.Data
