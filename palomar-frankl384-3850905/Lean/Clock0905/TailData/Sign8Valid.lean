module

public import Clock0905.TailData.Sign8Part00
public import Clock0905.TailData.Sign8Part01
public import Clock0905.TailData.Sign8Part02
public import Clock0905.TailData.Sign8Part03
public import Clock0905.TailData.Sign8Part04
public import Clock0905.TailData.Sign8Part05
public import Clock0905.TailData.Sign8Part06
public import Clock0905.TailData.Sign8Part07
public import Clock0905.TailData.Sign8Part08
public import Clock0905.TailData.Sign8Part09
public import Clock0905.TailData.Sign8Part10
public import Clock0905.TailData.Sign8Part11
public import Clock0905.TailData.Sign8Part12
public import Clock0905.TailData.Sign8Part13
public import Clock0905.TailData.Sign8Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign8Rows : Vector (Subtype (fun i : Fin 233 => signRow sign8 i = true)) 233 := #v[⟨0,sign8Row0⟩,⟨1,sign8Row1⟩,⟨2,sign8Row2⟩,⟨3,sign8Row3⟩,⟨4,sign8Row4⟩,⟨5,sign8Row5⟩,⟨6,sign8Row6⟩,⟨7,sign8Row7⟩,⟨8,sign8Row8⟩,⟨9,sign8Row9⟩,⟨10,sign8Row10⟩,⟨11,sign8Row11⟩,⟨12,sign8Row12⟩,⟨13,sign8Row13⟩,⟨14,sign8Row14⟩,⟨15,sign8Row15⟩,⟨16,sign8Row16⟩,⟨17,sign8Row17⟩,⟨18,sign8Row18⟩,⟨19,sign8Row19⟩,⟨20,sign8Row20⟩,⟨21,sign8Row21⟩,⟨22,sign8Row22⟩,⟨23,sign8Row23⟩,⟨24,sign8Row24⟩,⟨25,sign8Row25⟩,⟨26,sign8Row26⟩,⟨27,sign8Row27⟩,⟨28,sign8Row28⟩,⟨29,sign8Row29⟩,⟨30,sign8Row30⟩,⟨31,sign8Row31⟩,⟨32,sign8Row32⟩,⟨33,sign8Row33⟩,⟨34,sign8Row34⟩,⟨35,sign8Row35⟩,⟨36,sign8Row36⟩,⟨37,sign8Row37⟩,⟨38,sign8Row38⟩,⟨39,sign8Row39⟩,⟨40,sign8Row40⟩,⟨41,sign8Row41⟩,⟨42,sign8Row42⟩,⟨43,sign8Row43⟩,⟨44,sign8Row44⟩,⟨45,sign8Row45⟩,⟨46,sign8Row46⟩,⟨47,sign8Row47⟩,⟨48,sign8Row48⟩,⟨49,sign8Row49⟩,⟨50,sign8Row50⟩,⟨51,sign8Row51⟩,⟨52,sign8Row52⟩,⟨53,sign8Row53⟩,⟨54,sign8Row54⟩,⟨55,sign8Row55⟩,⟨56,sign8Row56⟩,⟨57,sign8Row57⟩,⟨58,sign8Row58⟩,⟨59,sign8Row59⟩,⟨60,sign8Row60⟩,⟨61,sign8Row61⟩,⟨62,sign8Row62⟩,⟨63,sign8Row63⟩,⟨64,sign8Row64⟩,⟨65,sign8Row65⟩,⟨66,sign8Row66⟩,⟨67,sign8Row67⟩,⟨68,sign8Row68⟩,⟨69,sign8Row69⟩,⟨70,sign8Row70⟩,⟨71,sign8Row71⟩,⟨72,sign8Row72⟩,⟨73,sign8Row73⟩,⟨74,sign8Row74⟩,⟨75,sign8Row75⟩,⟨76,sign8Row76⟩,⟨77,sign8Row77⟩,⟨78,sign8Row78⟩,⟨79,sign8Row79⟩,⟨80,sign8Row80⟩,⟨81,sign8Row81⟩,⟨82,sign8Row82⟩,⟨83,sign8Row83⟩,⟨84,sign8Row84⟩,⟨85,sign8Row85⟩,⟨86,sign8Row86⟩,⟨87,sign8Row87⟩,⟨88,sign8Row88⟩,⟨89,sign8Row89⟩,⟨90,sign8Row90⟩,⟨91,sign8Row91⟩,⟨92,sign8Row92⟩,⟨93,sign8Row93⟩,⟨94,sign8Row94⟩,⟨95,sign8Row95⟩,⟨96,sign8Row96⟩,⟨97,sign8Row97⟩,⟨98,sign8Row98⟩,⟨99,sign8Row99⟩,⟨100,sign8Row100⟩,⟨101,sign8Row101⟩,⟨102,sign8Row102⟩,⟨103,sign8Row103⟩,⟨104,sign8Row104⟩,⟨105,sign8Row105⟩,⟨106,sign8Row106⟩,⟨107,sign8Row107⟩,⟨108,sign8Row108⟩,⟨109,sign8Row109⟩,⟨110,sign8Row110⟩,⟨111,sign8Row111⟩,⟨112,sign8Row112⟩,⟨113,sign8Row113⟩,⟨114,sign8Row114⟩,⟨115,sign8Row115⟩,⟨116,sign8Row116⟩,⟨117,sign8Row117⟩,⟨118,sign8Row118⟩,⟨119,sign8Row119⟩,⟨120,sign8Row120⟩,⟨121,sign8Row121⟩,⟨122,sign8Row122⟩,⟨123,sign8Row123⟩,⟨124,sign8Row124⟩,⟨125,sign8Row125⟩,⟨126,sign8Row126⟩,⟨127,sign8Row127⟩,⟨128,sign8Row128⟩,⟨129,sign8Row129⟩,⟨130,sign8Row130⟩,⟨131,sign8Row131⟩,⟨132,sign8Row132⟩,⟨133,sign8Row133⟩,⟨134,sign8Row134⟩,⟨135,sign8Row135⟩,⟨136,sign8Row136⟩,⟨137,sign8Row137⟩,⟨138,sign8Row138⟩,⟨139,sign8Row139⟩,⟨140,sign8Row140⟩,⟨141,sign8Row141⟩,⟨142,sign8Row142⟩,⟨143,sign8Row143⟩,⟨144,sign8Row144⟩,⟨145,sign8Row145⟩,⟨146,sign8Row146⟩,⟨147,sign8Row147⟩,⟨148,sign8Row148⟩,⟨149,sign8Row149⟩,⟨150,sign8Row150⟩,⟨151,sign8Row151⟩,⟨152,sign8Row152⟩,⟨153,sign8Row153⟩,⟨154,sign8Row154⟩,⟨155,sign8Row155⟩,⟨156,sign8Row156⟩,⟨157,sign8Row157⟩,⟨158,sign8Row158⟩,⟨159,sign8Row159⟩,⟨160,sign8Row160⟩,⟨161,sign8Row161⟩,⟨162,sign8Row162⟩,⟨163,sign8Row163⟩,⟨164,sign8Row164⟩,⟨165,sign8Row165⟩,⟨166,sign8Row166⟩,⟨167,sign8Row167⟩,⟨168,sign8Row168⟩,⟨169,sign8Row169⟩,⟨170,sign8Row170⟩,⟨171,sign8Row171⟩,⟨172,sign8Row172⟩,⟨173,sign8Row173⟩,⟨174,sign8Row174⟩,⟨175,sign8Row175⟩,⟨176,sign8Row176⟩,⟨177,sign8Row177⟩,⟨178,sign8Row178⟩,⟨179,sign8Row179⟩,⟨180,sign8Row180⟩,⟨181,sign8Row181⟩,⟨182,sign8Row182⟩,⟨183,sign8Row183⟩,⟨184,sign8Row184⟩,⟨185,sign8Row185⟩,⟨186,sign8Row186⟩,⟨187,sign8Row187⟩,⟨188,sign8Row188⟩,⟨189,sign8Row189⟩,⟨190,sign8Row190⟩,⟨191,sign8Row191⟩,⟨192,sign8Row192⟩,⟨193,sign8Row193⟩,⟨194,sign8Row194⟩,⟨195,sign8Row195⟩,⟨196,sign8Row196⟩,⟨197,sign8Row197⟩,⟨198,sign8Row198⟩,⟨199,sign8Row199⟩,⟨200,sign8Row200⟩,⟨201,sign8Row201⟩,⟨202,sign8Row202⟩,⟨203,sign8Row203⟩,⟨204,sign8Row204⟩,⟨205,sign8Row205⟩,⟨206,sign8Row206⟩,⟨207,sign8Row207⟩,⟨208,sign8Row208⟩,⟨209,sign8Row209⟩,⟨210,sign8Row210⟩,⟨211,sign8Row211⟩,⟨212,sign8Row212⟩,⟨213,sign8Row213⟩,⟨214,sign8Row214⟩,⟨215,sign8Row215⟩,⟨216,sign8Row216⟩,⟨217,sign8Row217⟩,⟨218,sign8Row218⟩,⟨219,sign8Row219⟩,⟨220,sign8Row220⟩,⟨221,sign8Row221⟩,⟨222,sign8Row222⟩,⟨223,sign8Row223⟩,⟨224,sign8Row224⟩,⟨225,sign8Row225⟩,⟨226,sign8Row226⟩,⟨227,sign8Row227⟩,⟨228,sign8Row228⟩,⟨229,sign8Row229⟩,⟨230,sign8Row230⟩,⟨231,sign8Row231⟩,⟨232,sign8Row232⟩]
theorem sign8Valid (i : Fin 233) : signRow sign8 i = true := by
  have ok : ∀ j : Fin 233, (sign8Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign8Rows[i].property

end Frankl.Clock0905.Data
