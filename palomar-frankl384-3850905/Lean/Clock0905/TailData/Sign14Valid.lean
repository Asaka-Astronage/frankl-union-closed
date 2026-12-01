module

public import Clock0905.TailData.Sign14Part00
public import Clock0905.TailData.Sign14Part01
public import Clock0905.TailData.Sign14Part02
public import Clock0905.TailData.Sign14Part03
public import Clock0905.TailData.Sign14Part04
public import Clock0905.TailData.Sign14Part05
public import Clock0905.TailData.Sign14Part06
public import Clock0905.TailData.Sign14Part07
public import Clock0905.TailData.Sign14Part08
public import Clock0905.TailData.Sign14Part09
public import Clock0905.TailData.Sign14Part10
public import Clock0905.TailData.Sign14Part11
public import Clock0905.TailData.Sign14Part12
public import Clock0905.TailData.Sign14Part13
public import Clock0905.TailData.Sign14Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign14Rows : Vector (Subtype (fun i : Fin 233 => signRow sign14 i = true)) 233 := #v[⟨0,sign14Row0⟩,⟨1,sign14Row1⟩,⟨2,sign14Row2⟩,⟨3,sign14Row3⟩,⟨4,sign14Row4⟩,⟨5,sign14Row5⟩,⟨6,sign14Row6⟩,⟨7,sign14Row7⟩,⟨8,sign14Row8⟩,⟨9,sign14Row9⟩,⟨10,sign14Row10⟩,⟨11,sign14Row11⟩,⟨12,sign14Row12⟩,⟨13,sign14Row13⟩,⟨14,sign14Row14⟩,⟨15,sign14Row15⟩,⟨16,sign14Row16⟩,⟨17,sign14Row17⟩,⟨18,sign14Row18⟩,⟨19,sign14Row19⟩,⟨20,sign14Row20⟩,⟨21,sign14Row21⟩,⟨22,sign14Row22⟩,⟨23,sign14Row23⟩,⟨24,sign14Row24⟩,⟨25,sign14Row25⟩,⟨26,sign14Row26⟩,⟨27,sign14Row27⟩,⟨28,sign14Row28⟩,⟨29,sign14Row29⟩,⟨30,sign14Row30⟩,⟨31,sign14Row31⟩,⟨32,sign14Row32⟩,⟨33,sign14Row33⟩,⟨34,sign14Row34⟩,⟨35,sign14Row35⟩,⟨36,sign14Row36⟩,⟨37,sign14Row37⟩,⟨38,sign14Row38⟩,⟨39,sign14Row39⟩,⟨40,sign14Row40⟩,⟨41,sign14Row41⟩,⟨42,sign14Row42⟩,⟨43,sign14Row43⟩,⟨44,sign14Row44⟩,⟨45,sign14Row45⟩,⟨46,sign14Row46⟩,⟨47,sign14Row47⟩,⟨48,sign14Row48⟩,⟨49,sign14Row49⟩,⟨50,sign14Row50⟩,⟨51,sign14Row51⟩,⟨52,sign14Row52⟩,⟨53,sign14Row53⟩,⟨54,sign14Row54⟩,⟨55,sign14Row55⟩,⟨56,sign14Row56⟩,⟨57,sign14Row57⟩,⟨58,sign14Row58⟩,⟨59,sign14Row59⟩,⟨60,sign14Row60⟩,⟨61,sign14Row61⟩,⟨62,sign14Row62⟩,⟨63,sign14Row63⟩,⟨64,sign14Row64⟩,⟨65,sign14Row65⟩,⟨66,sign14Row66⟩,⟨67,sign14Row67⟩,⟨68,sign14Row68⟩,⟨69,sign14Row69⟩,⟨70,sign14Row70⟩,⟨71,sign14Row71⟩,⟨72,sign14Row72⟩,⟨73,sign14Row73⟩,⟨74,sign14Row74⟩,⟨75,sign14Row75⟩,⟨76,sign14Row76⟩,⟨77,sign14Row77⟩,⟨78,sign14Row78⟩,⟨79,sign14Row79⟩,⟨80,sign14Row80⟩,⟨81,sign14Row81⟩,⟨82,sign14Row82⟩,⟨83,sign14Row83⟩,⟨84,sign14Row84⟩,⟨85,sign14Row85⟩,⟨86,sign14Row86⟩,⟨87,sign14Row87⟩,⟨88,sign14Row88⟩,⟨89,sign14Row89⟩,⟨90,sign14Row90⟩,⟨91,sign14Row91⟩,⟨92,sign14Row92⟩,⟨93,sign14Row93⟩,⟨94,sign14Row94⟩,⟨95,sign14Row95⟩,⟨96,sign14Row96⟩,⟨97,sign14Row97⟩,⟨98,sign14Row98⟩,⟨99,sign14Row99⟩,⟨100,sign14Row100⟩,⟨101,sign14Row101⟩,⟨102,sign14Row102⟩,⟨103,sign14Row103⟩,⟨104,sign14Row104⟩,⟨105,sign14Row105⟩,⟨106,sign14Row106⟩,⟨107,sign14Row107⟩,⟨108,sign14Row108⟩,⟨109,sign14Row109⟩,⟨110,sign14Row110⟩,⟨111,sign14Row111⟩,⟨112,sign14Row112⟩,⟨113,sign14Row113⟩,⟨114,sign14Row114⟩,⟨115,sign14Row115⟩,⟨116,sign14Row116⟩,⟨117,sign14Row117⟩,⟨118,sign14Row118⟩,⟨119,sign14Row119⟩,⟨120,sign14Row120⟩,⟨121,sign14Row121⟩,⟨122,sign14Row122⟩,⟨123,sign14Row123⟩,⟨124,sign14Row124⟩,⟨125,sign14Row125⟩,⟨126,sign14Row126⟩,⟨127,sign14Row127⟩,⟨128,sign14Row128⟩,⟨129,sign14Row129⟩,⟨130,sign14Row130⟩,⟨131,sign14Row131⟩,⟨132,sign14Row132⟩,⟨133,sign14Row133⟩,⟨134,sign14Row134⟩,⟨135,sign14Row135⟩,⟨136,sign14Row136⟩,⟨137,sign14Row137⟩,⟨138,sign14Row138⟩,⟨139,sign14Row139⟩,⟨140,sign14Row140⟩,⟨141,sign14Row141⟩,⟨142,sign14Row142⟩,⟨143,sign14Row143⟩,⟨144,sign14Row144⟩,⟨145,sign14Row145⟩,⟨146,sign14Row146⟩,⟨147,sign14Row147⟩,⟨148,sign14Row148⟩,⟨149,sign14Row149⟩,⟨150,sign14Row150⟩,⟨151,sign14Row151⟩,⟨152,sign14Row152⟩,⟨153,sign14Row153⟩,⟨154,sign14Row154⟩,⟨155,sign14Row155⟩,⟨156,sign14Row156⟩,⟨157,sign14Row157⟩,⟨158,sign14Row158⟩,⟨159,sign14Row159⟩,⟨160,sign14Row160⟩,⟨161,sign14Row161⟩,⟨162,sign14Row162⟩,⟨163,sign14Row163⟩,⟨164,sign14Row164⟩,⟨165,sign14Row165⟩,⟨166,sign14Row166⟩,⟨167,sign14Row167⟩,⟨168,sign14Row168⟩,⟨169,sign14Row169⟩,⟨170,sign14Row170⟩,⟨171,sign14Row171⟩,⟨172,sign14Row172⟩,⟨173,sign14Row173⟩,⟨174,sign14Row174⟩,⟨175,sign14Row175⟩,⟨176,sign14Row176⟩,⟨177,sign14Row177⟩,⟨178,sign14Row178⟩,⟨179,sign14Row179⟩,⟨180,sign14Row180⟩,⟨181,sign14Row181⟩,⟨182,sign14Row182⟩,⟨183,sign14Row183⟩,⟨184,sign14Row184⟩,⟨185,sign14Row185⟩,⟨186,sign14Row186⟩,⟨187,sign14Row187⟩,⟨188,sign14Row188⟩,⟨189,sign14Row189⟩,⟨190,sign14Row190⟩,⟨191,sign14Row191⟩,⟨192,sign14Row192⟩,⟨193,sign14Row193⟩,⟨194,sign14Row194⟩,⟨195,sign14Row195⟩,⟨196,sign14Row196⟩,⟨197,sign14Row197⟩,⟨198,sign14Row198⟩,⟨199,sign14Row199⟩,⟨200,sign14Row200⟩,⟨201,sign14Row201⟩,⟨202,sign14Row202⟩,⟨203,sign14Row203⟩,⟨204,sign14Row204⟩,⟨205,sign14Row205⟩,⟨206,sign14Row206⟩,⟨207,sign14Row207⟩,⟨208,sign14Row208⟩,⟨209,sign14Row209⟩,⟨210,sign14Row210⟩,⟨211,sign14Row211⟩,⟨212,sign14Row212⟩,⟨213,sign14Row213⟩,⟨214,sign14Row214⟩,⟨215,sign14Row215⟩,⟨216,sign14Row216⟩,⟨217,sign14Row217⟩,⟨218,sign14Row218⟩,⟨219,sign14Row219⟩,⟨220,sign14Row220⟩,⟨221,sign14Row221⟩,⟨222,sign14Row222⟩,⟨223,sign14Row223⟩,⟨224,sign14Row224⟩,⟨225,sign14Row225⟩,⟨226,sign14Row226⟩,⟨227,sign14Row227⟩,⟨228,sign14Row228⟩,⟨229,sign14Row229⟩,⟨230,sign14Row230⟩,⟨231,sign14Row231⟩,⟨232,sign14Row232⟩]
theorem sign14Valid (i : Fin 233) : signRow sign14 i = true := by
  have ok : ∀ j : Fin 233, (sign14Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign14Rows[i].property

end Frankl.Clock0905.Data
