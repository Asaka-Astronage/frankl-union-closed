module

public import Clock0905.TailData.Sign4Part00
public import Clock0905.TailData.Sign4Part01
public import Clock0905.TailData.Sign4Part02
public import Clock0905.TailData.Sign4Part03
public import Clock0905.TailData.Sign4Part04
public import Clock0905.TailData.Sign4Part05
public import Clock0905.TailData.Sign4Part06
public import Clock0905.TailData.Sign4Part07
public import Clock0905.TailData.Sign4Part08
public import Clock0905.TailData.Sign4Part09
public import Clock0905.TailData.Sign4Part10
public import Clock0905.TailData.Sign4Part11
public import Clock0905.TailData.Sign4Part12
public import Clock0905.TailData.Sign4Part13
public import Clock0905.TailData.Sign4Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign4Rows : Vector (Subtype (fun i : Fin 233 => signRow sign4 i = true)) 233 := #v[⟨0,sign4Row0⟩,⟨1,sign4Row1⟩,⟨2,sign4Row2⟩,⟨3,sign4Row3⟩,⟨4,sign4Row4⟩,⟨5,sign4Row5⟩,⟨6,sign4Row6⟩,⟨7,sign4Row7⟩,⟨8,sign4Row8⟩,⟨9,sign4Row9⟩,⟨10,sign4Row10⟩,⟨11,sign4Row11⟩,⟨12,sign4Row12⟩,⟨13,sign4Row13⟩,⟨14,sign4Row14⟩,⟨15,sign4Row15⟩,⟨16,sign4Row16⟩,⟨17,sign4Row17⟩,⟨18,sign4Row18⟩,⟨19,sign4Row19⟩,⟨20,sign4Row20⟩,⟨21,sign4Row21⟩,⟨22,sign4Row22⟩,⟨23,sign4Row23⟩,⟨24,sign4Row24⟩,⟨25,sign4Row25⟩,⟨26,sign4Row26⟩,⟨27,sign4Row27⟩,⟨28,sign4Row28⟩,⟨29,sign4Row29⟩,⟨30,sign4Row30⟩,⟨31,sign4Row31⟩,⟨32,sign4Row32⟩,⟨33,sign4Row33⟩,⟨34,sign4Row34⟩,⟨35,sign4Row35⟩,⟨36,sign4Row36⟩,⟨37,sign4Row37⟩,⟨38,sign4Row38⟩,⟨39,sign4Row39⟩,⟨40,sign4Row40⟩,⟨41,sign4Row41⟩,⟨42,sign4Row42⟩,⟨43,sign4Row43⟩,⟨44,sign4Row44⟩,⟨45,sign4Row45⟩,⟨46,sign4Row46⟩,⟨47,sign4Row47⟩,⟨48,sign4Row48⟩,⟨49,sign4Row49⟩,⟨50,sign4Row50⟩,⟨51,sign4Row51⟩,⟨52,sign4Row52⟩,⟨53,sign4Row53⟩,⟨54,sign4Row54⟩,⟨55,sign4Row55⟩,⟨56,sign4Row56⟩,⟨57,sign4Row57⟩,⟨58,sign4Row58⟩,⟨59,sign4Row59⟩,⟨60,sign4Row60⟩,⟨61,sign4Row61⟩,⟨62,sign4Row62⟩,⟨63,sign4Row63⟩,⟨64,sign4Row64⟩,⟨65,sign4Row65⟩,⟨66,sign4Row66⟩,⟨67,sign4Row67⟩,⟨68,sign4Row68⟩,⟨69,sign4Row69⟩,⟨70,sign4Row70⟩,⟨71,sign4Row71⟩,⟨72,sign4Row72⟩,⟨73,sign4Row73⟩,⟨74,sign4Row74⟩,⟨75,sign4Row75⟩,⟨76,sign4Row76⟩,⟨77,sign4Row77⟩,⟨78,sign4Row78⟩,⟨79,sign4Row79⟩,⟨80,sign4Row80⟩,⟨81,sign4Row81⟩,⟨82,sign4Row82⟩,⟨83,sign4Row83⟩,⟨84,sign4Row84⟩,⟨85,sign4Row85⟩,⟨86,sign4Row86⟩,⟨87,sign4Row87⟩,⟨88,sign4Row88⟩,⟨89,sign4Row89⟩,⟨90,sign4Row90⟩,⟨91,sign4Row91⟩,⟨92,sign4Row92⟩,⟨93,sign4Row93⟩,⟨94,sign4Row94⟩,⟨95,sign4Row95⟩,⟨96,sign4Row96⟩,⟨97,sign4Row97⟩,⟨98,sign4Row98⟩,⟨99,sign4Row99⟩,⟨100,sign4Row100⟩,⟨101,sign4Row101⟩,⟨102,sign4Row102⟩,⟨103,sign4Row103⟩,⟨104,sign4Row104⟩,⟨105,sign4Row105⟩,⟨106,sign4Row106⟩,⟨107,sign4Row107⟩,⟨108,sign4Row108⟩,⟨109,sign4Row109⟩,⟨110,sign4Row110⟩,⟨111,sign4Row111⟩,⟨112,sign4Row112⟩,⟨113,sign4Row113⟩,⟨114,sign4Row114⟩,⟨115,sign4Row115⟩,⟨116,sign4Row116⟩,⟨117,sign4Row117⟩,⟨118,sign4Row118⟩,⟨119,sign4Row119⟩,⟨120,sign4Row120⟩,⟨121,sign4Row121⟩,⟨122,sign4Row122⟩,⟨123,sign4Row123⟩,⟨124,sign4Row124⟩,⟨125,sign4Row125⟩,⟨126,sign4Row126⟩,⟨127,sign4Row127⟩,⟨128,sign4Row128⟩,⟨129,sign4Row129⟩,⟨130,sign4Row130⟩,⟨131,sign4Row131⟩,⟨132,sign4Row132⟩,⟨133,sign4Row133⟩,⟨134,sign4Row134⟩,⟨135,sign4Row135⟩,⟨136,sign4Row136⟩,⟨137,sign4Row137⟩,⟨138,sign4Row138⟩,⟨139,sign4Row139⟩,⟨140,sign4Row140⟩,⟨141,sign4Row141⟩,⟨142,sign4Row142⟩,⟨143,sign4Row143⟩,⟨144,sign4Row144⟩,⟨145,sign4Row145⟩,⟨146,sign4Row146⟩,⟨147,sign4Row147⟩,⟨148,sign4Row148⟩,⟨149,sign4Row149⟩,⟨150,sign4Row150⟩,⟨151,sign4Row151⟩,⟨152,sign4Row152⟩,⟨153,sign4Row153⟩,⟨154,sign4Row154⟩,⟨155,sign4Row155⟩,⟨156,sign4Row156⟩,⟨157,sign4Row157⟩,⟨158,sign4Row158⟩,⟨159,sign4Row159⟩,⟨160,sign4Row160⟩,⟨161,sign4Row161⟩,⟨162,sign4Row162⟩,⟨163,sign4Row163⟩,⟨164,sign4Row164⟩,⟨165,sign4Row165⟩,⟨166,sign4Row166⟩,⟨167,sign4Row167⟩,⟨168,sign4Row168⟩,⟨169,sign4Row169⟩,⟨170,sign4Row170⟩,⟨171,sign4Row171⟩,⟨172,sign4Row172⟩,⟨173,sign4Row173⟩,⟨174,sign4Row174⟩,⟨175,sign4Row175⟩,⟨176,sign4Row176⟩,⟨177,sign4Row177⟩,⟨178,sign4Row178⟩,⟨179,sign4Row179⟩,⟨180,sign4Row180⟩,⟨181,sign4Row181⟩,⟨182,sign4Row182⟩,⟨183,sign4Row183⟩,⟨184,sign4Row184⟩,⟨185,sign4Row185⟩,⟨186,sign4Row186⟩,⟨187,sign4Row187⟩,⟨188,sign4Row188⟩,⟨189,sign4Row189⟩,⟨190,sign4Row190⟩,⟨191,sign4Row191⟩,⟨192,sign4Row192⟩,⟨193,sign4Row193⟩,⟨194,sign4Row194⟩,⟨195,sign4Row195⟩,⟨196,sign4Row196⟩,⟨197,sign4Row197⟩,⟨198,sign4Row198⟩,⟨199,sign4Row199⟩,⟨200,sign4Row200⟩,⟨201,sign4Row201⟩,⟨202,sign4Row202⟩,⟨203,sign4Row203⟩,⟨204,sign4Row204⟩,⟨205,sign4Row205⟩,⟨206,sign4Row206⟩,⟨207,sign4Row207⟩,⟨208,sign4Row208⟩,⟨209,sign4Row209⟩,⟨210,sign4Row210⟩,⟨211,sign4Row211⟩,⟨212,sign4Row212⟩,⟨213,sign4Row213⟩,⟨214,sign4Row214⟩,⟨215,sign4Row215⟩,⟨216,sign4Row216⟩,⟨217,sign4Row217⟩,⟨218,sign4Row218⟩,⟨219,sign4Row219⟩,⟨220,sign4Row220⟩,⟨221,sign4Row221⟩,⟨222,sign4Row222⟩,⟨223,sign4Row223⟩,⟨224,sign4Row224⟩,⟨225,sign4Row225⟩,⟨226,sign4Row226⟩,⟨227,sign4Row227⟩,⟨228,sign4Row228⟩,⟨229,sign4Row229⟩,⟨230,sign4Row230⟩,⟨231,sign4Row231⟩,⟨232,sign4Row232⟩]
theorem sign4Valid (i : Fin 233) : signRow sign4 i = true := by
  have ok : ∀ j : Fin 233, (sign4Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign4Rows[i].property

end Frankl.Clock0905.Data
