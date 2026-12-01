module

public import Clock0905.TailData.Sign3Part00
public import Clock0905.TailData.Sign3Part01
public import Clock0905.TailData.Sign3Part02
public import Clock0905.TailData.Sign3Part03
public import Clock0905.TailData.Sign3Part04
public import Clock0905.TailData.Sign3Part05
public import Clock0905.TailData.Sign3Part06
public import Clock0905.TailData.Sign3Part07
public import Clock0905.TailData.Sign3Part08
public import Clock0905.TailData.Sign3Part09
public import Clock0905.TailData.Sign3Part10
public import Clock0905.TailData.Sign3Part11
public import Clock0905.TailData.Sign3Part12
public import Clock0905.TailData.Sign3Part13
public import Clock0905.TailData.Sign3Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign3Rows : Vector (Subtype (fun i : Fin 233 => signRow sign3 i = true)) 233 := #v[⟨0,sign3Row0⟩,⟨1,sign3Row1⟩,⟨2,sign3Row2⟩,⟨3,sign3Row3⟩,⟨4,sign3Row4⟩,⟨5,sign3Row5⟩,⟨6,sign3Row6⟩,⟨7,sign3Row7⟩,⟨8,sign3Row8⟩,⟨9,sign3Row9⟩,⟨10,sign3Row10⟩,⟨11,sign3Row11⟩,⟨12,sign3Row12⟩,⟨13,sign3Row13⟩,⟨14,sign3Row14⟩,⟨15,sign3Row15⟩,⟨16,sign3Row16⟩,⟨17,sign3Row17⟩,⟨18,sign3Row18⟩,⟨19,sign3Row19⟩,⟨20,sign3Row20⟩,⟨21,sign3Row21⟩,⟨22,sign3Row22⟩,⟨23,sign3Row23⟩,⟨24,sign3Row24⟩,⟨25,sign3Row25⟩,⟨26,sign3Row26⟩,⟨27,sign3Row27⟩,⟨28,sign3Row28⟩,⟨29,sign3Row29⟩,⟨30,sign3Row30⟩,⟨31,sign3Row31⟩,⟨32,sign3Row32⟩,⟨33,sign3Row33⟩,⟨34,sign3Row34⟩,⟨35,sign3Row35⟩,⟨36,sign3Row36⟩,⟨37,sign3Row37⟩,⟨38,sign3Row38⟩,⟨39,sign3Row39⟩,⟨40,sign3Row40⟩,⟨41,sign3Row41⟩,⟨42,sign3Row42⟩,⟨43,sign3Row43⟩,⟨44,sign3Row44⟩,⟨45,sign3Row45⟩,⟨46,sign3Row46⟩,⟨47,sign3Row47⟩,⟨48,sign3Row48⟩,⟨49,sign3Row49⟩,⟨50,sign3Row50⟩,⟨51,sign3Row51⟩,⟨52,sign3Row52⟩,⟨53,sign3Row53⟩,⟨54,sign3Row54⟩,⟨55,sign3Row55⟩,⟨56,sign3Row56⟩,⟨57,sign3Row57⟩,⟨58,sign3Row58⟩,⟨59,sign3Row59⟩,⟨60,sign3Row60⟩,⟨61,sign3Row61⟩,⟨62,sign3Row62⟩,⟨63,sign3Row63⟩,⟨64,sign3Row64⟩,⟨65,sign3Row65⟩,⟨66,sign3Row66⟩,⟨67,sign3Row67⟩,⟨68,sign3Row68⟩,⟨69,sign3Row69⟩,⟨70,sign3Row70⟩,⟨71,sign3Row71⟩,⟨72,sign3Row72⟩,⟨73,sign3Row73⟩,⟨74,sign3Row74⟩,⟨75,sign3Row75⟩,⟨76,sign3Row76⟩,⟨77,sign3Row77⟩,⟨78,sign3Row78⟩,⟨79,sign3Row79⟩,⟨80,sign3Row80⟩,⟨81,sign3Row81⟩,⟨82,sign3Row82⟩,⟨83,sign3Row83⟩,⟨84,sign3Row84⟩,⟨85,sign3Row85⟩,⟨86,sign3Row86⟩,⟨87,sign3Row87⟩,⟨88,sign3Row88⟩,⟨89,sign3Row89⟩,⟨90,sign3Row90⟩,⟨91,sign3Row91⟩,⟨92,sign3Row92⟩,⟨93,sign3Row93⟩,⟨94,sign3Row94⟩,⟨95,sign3Row95⟩,⟨96,sign3Row96⟩,⟨97,sign3Row97⟩,⟨98,sign3Row98⟩,⟨99,sign3Row99⟩,⟨100,sign3Row100⟩,⟨101,sign3Row101⟩,⟨102,sign3Row102⟩,⟨103,sign3Row103⟩,⟨104,sign3Row104⟩,⟨105,sign3Row105⟩,⟨106,sign3Row106⟩,⟨107,sign3Row107⟩,⟨108,sign3Row108⟩,⟨109,sign3Row109⟩,⟨110,sign3Row110⟩,⟨111,sign3Row111⟩,⟨112,sign3Row112⟩,⟨113,sign3Row113⟩,⟨114,sign3Row114⟩,⟨115,sign3Row115⟩,⟨116,sign3Row116⟩,⟨117,sign3Row117⟩,⟨118,sign3Row118⟩,⟨119,sign3Row119⟩,⟨120,sign3Row120⟩,⟨121,sign3Row121⟩,⟨122,sign3Row122⟩,⟨123,sign3Row123⟩,⟨124,sign3Row124⟩,⟨125,sign3Row125⟩,⟨126,sign3Row126⟩,⟨127,sign3Row127⟩,⟨128,sign3Row128⟩,⟨129,sign3Row129⟩,⟨130,sign3Row130⟩,⟨131,sign3Row131⟩,⟨132,sign3Row132⟩,⟨133,sign3Row133⟩,⟨134,sign3Row134⟩,⟨135,sign3Row135⟩,⟨136,sign3Row136⟩,⟨137,sign3Row137⟩,⟨138,sign3Row138⟩,⟨139,sign3Row139⟩,⟨140,sign3Row140⟩,⟨141,sign3Row141⟩,⟨142,sign3Row142⟩,⟨143,sign3Row143⟩,⟨144,sign3Row144⟩,⟨145,sign3Row145⟩,⟨146,sign3Row146⟩,⟨147,sign3Row147⟩,⟨148,sign3Row148⟩,⟨149,sign3Row149⟩,⟨150,sign3Row150⟩,⟨151,sign3Row151⟩,⟨152,sign3Row152⟩,⟨153,sign3Row153⟩,⟨154,sign3Row154⟩,⟨155,sign3Row155⟩,⟨156,sign3Row156⟩,⟨157,sign3Row157⟩,⟨158,sign3Row158⟩,⟨159,sign3Row159⟩,⟨160,sign3Row160⟩,⟨161,sign3Row161⟩,⟨162,sign3Row162⟩,⟨163,sign3Row163⟩,⟨164,sign3Row164⟩,⟨165,sign3Row165⟩,⟨166,sign3Row166⟩,⟨167,sign3Row167⟩,⟨168,sign3Row168⟩,⟨169,sign3Row169⟩,⟨170,sign3Row170⟩,⟨171,sign3Row171⟩,⟨172,sign3Row172⟩,⟨173,sign3Row173⟩,⟨174,sign3Row174⟩,⟨175,sign3Row175⟩,⟨176,sign3Row176⟩,⟨177,sign3Row177⟩,⟨178,sign3Row178⟩,⟨179,sign3Row179⟩,⟨180,sign3Row180⟩,⟨181,sign3Row181⟩,⟨182,sign3Row182⟩,⟨183,sign3Row183⟩,⟨184,sign3Row184⟩,⟨185,sign3Row185⟩,⟨186,sign3Row186⟩,⟨187,sign3Row187⟩,⟨188,sign3Row188⟩,⟨189,sign3Row189⟩,⟨190,sign3Row190⟩,⟨191,sign3Row191⟩,⟨192,sign3Row192⟩,⟨193,sign3Row193⟩,⟨194,sign3Row194⟩,⟨195,sign3Row195⟩,⟨196,sign3Row196⟩,⟨197,sign3Row197⟩,⟨198,sign3Row198⟩,⟨199,sign3Row199⟩,⟨200,sign3Row200⟩,⟨201,sign3Row201⟩,⟨202,sign3Row202⟩,⟨203,sign3Row203⟩,⟨204,sign3Row204⟩,⟨205,sign3Row205⟩,⟨206,sign3Row206⟩,⟨207,sign3Row207⟩,⟨208,sign3Row208⟩,⟨209,sign3Row209⟩,⟨210,sign3Row210⟩,⟨211,sign3Row211⟩,⟨212,sign3Row212⟩,⟨213,sign3Row213⟩,⟨214,sign3Row214⟩,⟨215,sign3Row215⟩,⟨216,sign3Row216⟩,⟨217,sign3Row217⟩,⟨218,sign3Row218⟩,⟨219,sign3Row219⟩,⟨220,sign3Row220⟩,⟨221,sign3Row221⟩,⟨222,sign3Row222⟩,⟨223,sign3Row223⟩,⟨224,sign3Row224⟩,⟨225,sign3Row225⟩,⟨226,sign3Row226⟩,⟨227,sign3Row227⟩,⟨228,sign3Row228⟩,⟨229,sign3Row229⟩,⟨230,sign3Row230⟩,⟨231,sign3Row231⟩,⟨232,sign3Row232⟩]
theorem sign3Valid (i : Fin 233) : signRow sign3 i = true := by
  have ok : ∀ j : Fin 233, (sign3Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign3Rows[i].property

end Frankl.Clock0905.Data
