module

public import Clock0905.TailData.Sign6Part00
public import Clock0905.TailData.Sign6Part01
public import Clock0905.TailData.Sign6Part02
public import Clock0905.TailData.Sign6Part03
public import Clock0905.TailData.Sign6Part04
public import Clock0905.TailData.Sign6Part05
public import Clock0905.TailData.Sign6Part06
public import Clock0905.TailData.Sign6Part07
public import Clock0905.TailData.Sign6Part08
public import Clock0905.TailData.Sign6Part09
public import Clock0905.TailData.Sign6Part10
public import Clock0905.TailData.Sign6Part11
public import Clock0905.TailData.Sign6Part12
public import Clock0905.TailData.Sign6Part13
public import Clock0905.TailData.Sign6Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign6Rows : Vector (Subtype (fun i : Fin 233 => signRow sign6 i = true)) 233 := #v[⟨0,sign6Row0⟩,⟨1,sign6Row1⟩,⟨2,sign6Row2⟩,⟨3,sign6Row3⟩,⟨4,sign6Row4⟩,⟨5,sign6Row5⟩,⟨6,sign6Row6⟩,⟨7,sign6Row7⟩,⟨8,sign6Row8⟩,⟨9,sign6Row9⟩,⟨10,sign6Row10⟩,⟨11,sign6Row11⟩,⟨12,sign6Row12⟩,⟨13,sign6Row13⟩,⟨14,sign6Row14⟩,⟨15,sign6Row15⟩,⟨16,sign6Row16⟩,⟨17,sign6Row17⟩,⟨18,sign6Row18⟩,⟨19,sign6Row19⟩,⟨20,sign6Row20⟩,⟨21,sign6Row21⟩,⟨22,sign6Row22⟩,⟨23,sign6Row23⟩,⟨24,sign6Row24⟩,⟨25,sign6Row25⟩,⟨26,sign6Row26⟩,⟨27,sign6Row27⟩,⟨28,sign6Row28⟩,⟨29,sign6Row29⟩,⟨30,sign6Row30⟩,⟨31,sign6Row31⟩,⟨32,sign6Row32⟩,⟨33,sign6Row33⟩,⟨34,sign6Row34⟩,⟨35,sign6Row35⟩,⟨36,sign6Row36⟩,⟨37,sign6Row37⟩,⟨38,sign6Row38⟩,⟨39,sign6Row39⟩,⟨40,sign6Row40⟩,⟨41,sign6Row41⟩,⟨42,sign6Row42⟩,⟨43,sign6Row43⟩,⟨44,sign6Row44⟩,⟨45,sign6Row45⟩,⟨46,sign6Row46⟩,⟨47,sign6Row47⟩,⟨48,sign6Row48⟩,⟨49,sign6Row49⟩,⟨50,sign6Row50⟩,⟨51,sign6Row51⟩,⟨52,sign6Row52⟩,⟨53,sign6Row53⟩,⟨54,sign6Row54⟩,⟨55,sign6Row55⟩,⟨56,sign6Row56⟩,⟨57,sign6Row57⟩,⟨58,sign6Row58⟩,⟨59,sign6Row59⟩,⟨60,sign6Row60⟩,⟨61,sign6Row61⟩,⟨62,sign6Row62⟩,⟨63,sign6Row63⟩,⟨64,sign6Row64⟩,⟨65,sign6Row65⟩,⟨66,sign6Row66⟩,⟨67,sign6Row67⟩,⟨68,sign6Row68⟩,⟨69,sign6Row69⟩,⟨70,sign6Row70⟩,⟨71,sign6Row71⟩,⟨72,sign6Row72⟩,⟨73,sign6Row73⟩,⟨74,sign6Row74⟩,⟨75,sign6Row75⟩,⟨76,sign6Row76⟩,⟨77,sign6Row77⟩,⟨78,sign6Row78⟩,⟨79,sign6Row79⟩,⟨80,sign6Row80⟩,⟨81,sign6Row81⟩,⟨82,sign6Row82⟩,⟨83,sign6Row83⟩,⟨84,sign6Row84⟩,⟨85,sign6Row85⟩,⟨86,sign6Row86⟩,⟨87,sign6Row87⟩,⟨88,sign6Row88⟩,⟨89,sign6Row89⟩,⟨90,sign6Row90⟩,⟨91,sign6Row91⟩,⟨92,sign6Row92⟩,⟨93,sign6Row93⟩,⟨94,sign6Row94⟩,⟨95,sign6Row95⟩,⟨96,sign6Row96⟩,⟨97,sign6Row97⟩,⟨98,sign6Row98⟩,⟨99,sign6Row99⟩,⟨100,sign6Row100⟩,⟨101,sign6Row101⟩,⟨102,sign6Row102⟩,⟨103,sign6Row103⟩,⟨104,sign6Row104⟩,⟨105,sign6Row105⟩,⟨106,sign6Row106⟩,⟨107,sign6Row107⟩,⟨108,sign6Row108⟩,⟨109,sign6Row109⟩,⟨110,sign6Row110⟩,⟨111,sign6Row111⟩,⟨112,sign6Row112⟩,⟨113,sign6Row113⟩,⟨114,sign6Row114⟩,⟨115,sign6Row115⟩,⟨116,sign6Row116⟩,⟨117,sign6Row117⟩,⟨118,sign6Row118⟩,⟨119,sign6Row119⟩,⟨120,sign6Row120⟩,⟨121,sign6Row121⟩,⟨122,sign6Row122⟩,⟨123,sign6Row123⟩,⟨124,sign6Row124⟩,⟨125,sign6Row125⟩,⟨126,sign6Row126⟩,⟨127,sign6Row127⟩,⟨128,sign6Row128⟩,⟨129,sign6Row129⟩,⟨130,sign6Row130⟩,⟨131,sign6Row131⟩,⟨132,sign6Row132⟩,⟨133,sign6Row133⟩,⟨134,sign6Row134⟩,⟨135,sign6Row135⟩,⟨136,sign6Row136⟩,⟨137,sign6Row137⟩,⟨138,sign6Row138⟩,⟨139,sign6Row139⟩,⟨140,sign6Row140⟩,⟨141,sign6Row141⟩,⟨142,sign6Row142⟩,⟨143,sign6Row143⟩,⟨144,sign6Row144⟩,⟨145,sign6Row145⟩,⟨146,sign6Row146⟩,⟨147,sign6Row147⟩,⟨148,sign6Row148⟩,⟨149,sign6Row149⟩,⟨150,sign6Row150⟩,⟨151,sign6Row151⟩,⟨152,sign6Row152⟩,⟨153,sign6Row153⟩,⟨154,sign6Row154⟩,⟨155,sign6Row155⟩,⟨156,sign6Row156⟩,⟨157,sign6Row157⟩,⟨158,sign6Row158⟩,⟨159,sign6Row159⟩,⟨160,sign6Row160⟩,⟨161,sign6Row161⟩,⟨162,sign6Row162⟩,⟨163,sign6Row163⟩,⟨164,sign6Row164⟩,⟨165,sign6Row165⟩,⟨166,sign6Row166⟩,⟨167,sign6Row167⟩,⟨168,sign6Row168⟩,⟨169,sign6Row169⟩,⟨170,sign6Row170⟩,⟨171,sign6Row171⟩,⟨172,sign6Row172⟩,⟨173,sign6Row173⟩,⟨174,sign6Row174⟩,⟨175,sign6Row175⟩,⟨176,sign6Row176⟩,⟨177,sign6Row177⟩,⟨178,sign6Row178⟩,⟨179,sign6Row179⟩,⟨180,sign6Row180⟩,⟨181,sign6Row181⟩,⟨182,sign6Row182⟩,⟨183,sign6Row183⟩,⟨184,sign6Row184⟩,⟨185,sign6Row185⟩,⟨186,sign6Row186⟩,⟨187,sign6Row187⟩,⟨188,sign6Row188⟩,⟨189,sign6Row189⟩,⟨190,sign6Row190⟩,⟨191,sign6Row191⟩,⟨192,sign6Row192⟩,⟨193,sign6Row193⟩,⟨194,sign6Row194⟩,⟨195,sign6Row195⟩,⟨196,sign6Row196⟩,⟨197,sign6Row197⟩,⟨198,sign6Row198⟩,⟨199,sign6Row199⟩,⟨200,sign6Row200⟩,⟨201,sign6Row201⟩,⟨202,sign6Row202⟩,⟨203,sign6Row203⟩,⟨204,sign6Row204⟩,⟨205,sign6Row205⟩,⟨206,sign6Row206⟩,⟨207,sign6Row207⟩,⟨208,sign6Row208⟩,⟨209,sign6Row209⟩,⟨210,sign6Row210⟩,⟨211,sign6Row211⟩,⟨212,sign6Row212⟩,⟨213,sign6Row213⟩,⟨214,sign6Row214⟩,⟨215,sign6Row215⟩,⟨216,sign6Row216⟩,⟨217,sign6Row217⟩,⟨218,sign6Row218⟩,⟨219,sign6Row219⟩,⟨220,sign6Row220⟩,⟨221,sign6Row221⟩,⟨222,sign6Row222⟩,⟨223,sign6Row223⟩,⟨224,sign6Row224⟩,⟨225,sign6Row225⟩,⟨226,sign6Row226⟩,⟨227,sign6Row227⟩,⟨228,sign6Row228⟩,⟨229,sign6Row229⟩,⟨230,sign6Row230⟩,⟨231,sign6Row231⟩,⟨232,sign6Row232⟩]
theorem sign6Valid (i : Fin 233) : signRow sign6 i = true := by
  have ok : ∀ j : Fin 233, (sign6Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign6Rows[i].property

end Frankl.Clock0905.Data
