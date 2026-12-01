module

public import Clock0905.TailData.Sign5Part00
public import Clock0905.TailData.Sign5Part01
public import Clock0905.TailData.Sign5Part02
public import Clock0905.TailData.Sign5Part03
public import Clock0905.TailData.Sign5Part04
public import Clock0905.TailData.Sign5Part05
public import Clock0905.TailData.Sign5Part06
public import Clock0905.TailData.Sign5Part07
public import Clock0905.TailData.Sign5Part08
public import Clock0905.TailData.Sign5Part09
public import Clock0905.TailData.Sign5Part10
public import Clock0905.TailData.Sign5Part11
public import Clock0905.TailData.Sign5Part12
public import Clock0905.TailData.Sign5Part13
public import Clock0905.TailData.Sign5Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign5Rows : Vector (Subtype (fun i : Fin 233 => signRow sign5 i = true)) 233 := #v[⟨0,sign5Row0⟩,⟨1,sign5Row1⟩,⟨2,sign5Row2⟩,⟨3,sign5Row3⟩,⟨4,sign5Row4⟩,⟨5,sign5Row5⟩,⟨6,sign5Row6⟩,⟨7,sign5Row7⟩,⟨8,sign5Row8⟩,⟨9,sign5Row9⟩,⟨10,sign5Row10⟩,⟨11,sign5Row11⟩,⟨12,sign5Row12⟩,⟨13,sign5Row13⟩,⟨14,sign5Row14⟩,⟨15,sign5Row15⟩,⟨16,sign5Row16⟩,⟨17,sign5Row17⟩,⟨18,sign5Row18⟩,⟨19,sign5Row19⟩,⟨20,sign5Row20⟩,⟨21,sign5Row21⟩,⟨22,sign5Row22⟩,⟨23,sign5Row23⟩,⟨24,sign5Row24⟩,⟨25,sign5Row25⟩,⟨26,sign5Row26⟩,⟨27,sign5Row27⟩,⟨28,sign5Row28⟩,⟨29,sign5Row29⟩,⟨30,sign5Row30⟩,⟨31,sign5Row31⟩,⟨32,sign5Row32⟩,⟨33,sign5Row33⟩,⟨34,sign5Row34⟩,⟨35,sign5Row35⟩,⟨36,sign5Row36⟩,⟨37,sign5Row37⟩,⟨38,sign5Row38⟩,⟨39,sign5Row39⟩,⟨40,sign5Row40⟩,⟨41,sign5Row41⟩,⟨42,sign5Row42⟩,⟨43,sign5Row43⟩,⟨44,sign5Row44⟩,⟨45,sign5Row45⟩,⟨46,sign5Row46⟩,⟨47,sign5Row47⟩,⟨48,sign5Row48⟩,⟨49,sign5Row49⟩,⟨50,sign5Row50⟩,⟨51,sign5Row51⟩,⟨52,sign5Row52⟩,⟨53,sign5Row53⟩,⟨54,sign5Row54⟩,⟨55,sign5Row55⟩,⟨56,sign5Row56⟩,⟨57,sign5Row57⟩,⟨58,sign5Row58⟩,⟨59,sign5Row59⟩,⟨60,sign5Row60⟩,⟨61,sign5Row61⟩,⟨62,sign5Row62⟩,⟨63,sign5Row63⟩,⟨64,sign5Row64⟩,⟨65,sign5Row65⟩,⟨66,sign5Row66⟩,⟨67,sign5Row67⟩,⟨68,sign5Row68⟩,⟨69,sign5Row69⟩,⟨70,sign5Row70⟩,⟨71,sign5Row71⟩,⟨72,sign5Row72⟩,⟨73,sign5Row73⟩,⟨74,sign5Row74⟩,⟨75,sign5Row75⟩,⟨76,sign5Row76⟩,⟨77,sign5Row77⟩,⟨78,sign5Row78⟩,⟨79,sign5Row79⟩,⟨80,sign5Row80⟩,⟨81,sign5Row81⟩,⟨82,sign5Row82⟩,⟨83,sign5Row83⟩,⟨84,sign5Row84⟩,⟨85,sign5Row85⟩,⟨86,sign5Row86⟩,⟨87,sign5Row87⟩,⟨88,sign5Row88⟩,⟨89,sign5Row89⟩,⟨90,sign5Row90⟩,⟨91,sign5Row91⟩,⟨92,sign5Row92⟩,⟨93,sign5Row93⟩,⟨94,sign5Row94⟩,⟨95,sign5Row95⟩,⟨96,sign5Row96⟩,⟨97,sign5Row97⟩,⟨98,sign5Row98⟩,⟨99,sign5Row99⟩,⟨100,sign5Row100⟩,⟨101,sign5Row101⟩,⟨102,sign5Row102⟩,⟨103,sign5Row103⟩,⟨104,sign5Row104⟩,⟨105,sign5Row105⟩,⟨106,sign5Row106⟩,⟨107,sign5Row107⟩,⟨108,sign5Row108⟩,⟨109,sign5Row109⟩,⟨110,sign5Row110⟩,⟨111,sign5Row111⟩,⟨112,sign5Row112⟩,⟨113,sign5Row113⟩,⟨114,sign5Row114⟩,⟨115,sign5Row115⟩,⟨116,sign5Row116⟩,⟨117,sign5Row117⟩,⟨118,sign5Row118⟩,⟨119,sign5Row119⟩,⟨120,sign5Row120⟩,⟨121,sign5Row121⟩,⟨122,sign5Row122⟩,⟨123,sign5Row123⟩,⟨124,sign5Row124⟩,⟨125,sign5Row125⟩,⟨126,sign5Row126⟩,⟨127,sign5Row127⟩,⟨128,sign5Row128⟩,⟨129,sign5Row129⟩,⟨130,sign5Row130⟩,⟨131,sign5Row131⟩,⟨132,sign5Row132⟩,⟨133,sign5Row133⟩,⟨134,sign5Row134⟩,⟨135,sign5Row135⟩,⟨136,sign5Row136⟩,⟨137,sign5Row137⟩,⟨138,sign5Row138⟩,⟨139,sign5Row139⟩,⟨140,sign5Row140⟩,⟨141,sign5Row141⟩,⟨142,sign5Row142⟩,⟨143,sign5Row143⟩,⟨144,sign5Row144⟩,⟨145,sign5Row145⟩,⟨146,sign5Row146⟩,⟨147,sign5Row147⟩,⟨148,sign5Row148⟩,⟨149,sign5Row149⟩,⟨150,sign5Row150⟩,⟨151,sign5Row151⟩,⟨152,sign5Row152⟩,⟨153,sign5Row153⟩,⟨154,sign5Row154⟩,⟨155,sign5Row155⟩,⟨156,sign5Row156⟩,⟨157,sign5Row157⟩,⟨158,sign5Row158⟩,⟨159,sign5Row159⟩,⟨160,sign5Row160⟩,⟨161,sign5Row161⟩,⟨162,sign5Row162⟩,⟨163,sign5Row163⟩,⟨164,sign5Row164⟩,⟨165,sign5Row165⟩,⟨166,sign5Row166⟩,⟨167,sign5Row167⟩,⟨168,sign5Row168⟩,⟨169,sign5Row169⟩,⟨170,sign5Row170⟩,⟨171,sign5Row171⟩,⟨172,sign5Row172⟩,⟨173,sign5Row173⟩,⟨174,sign5Row174⟩,⟨175,sign5Row175⟩,⟨176,sign5Row176⟩,⟨177,sign5Row177⟩,⟨178,sign5Row178⟩,⟨179,sign5Row179⟩,⟨180,sign5Row180⟩,⟨181,sign5Row181⟩,⟨182,sign5Row182⟩,⟨183,sign5Row183⟩,⟨184,sign5Row184⟩,⟨185,sign5Row185⟩,⟨186,sign5Row186⟩,⟨187,sign5Row187⟩,⟨188,sign5Row188⟩,⟨189,sign5Row189⟩,⟨190,sign5Row190⟩,⟨191,sign5Row191⟩,⟨192,sign5Row192⟩,⟨193,sign5Row193⟩,⟨194,sign5Row194⟩,⟨195,sign5Row195⟩,⟨196,sign5Row196⟩,⟨197,sign5Row197⟩,⟨198,sign5Row198⟩,⟨199,sign5Row199⟩,⟨200,sign5Row200⟩,⟨201,sign5Row201⟩,⟨202,sign5Row202⟩,⟨203,sign5Row203⟩,⟨204,sign5Row204⟩,⟨205,sign5Row205⟩,⟨206,sign5Row206⟩,⟨207,sign5Row207⟩,⟨208,sign5Row208⟩,⟨209,sign5Row209⟩,⟨210,sign5Row210⟩,⟨211,sign5Row211⟩,⟨212,sign5Row212⟩,⟨213,sign5Row213⟩,⟨214,sign5Row214⟩,⟨215,sign5Row215⟩,⟨216,sign5Row216⟩,⟨217,sign5Row217⟩,⟨218,sign5Row218⟩,⟨219,sign5Row219⟩,⟨220,sign5Row220⟩,⟨221,sign5Row221⟩,⟨222,sign5Row222⟩,⟨223,sign5Row223⟩,⟨224,sign5Row224⟩,⟨225,sign5Row225⟩,⟨226,sign5Row226⟩,⟨227,sign5Row227⟩,⟨228,sign5Row228⟩,⟨229,sign5Row229⟩,⟨230,sign5Row230⟩,⟨231,sign5Row231⟩,⟨232,sign5Row232⟩]
theorem sign5Valid (i : Fin 233) : signRow sign5 i = true := by
  have ok : ∀ j : Fin 233, (sign5Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign5Rows[i].property

end Frankl.Clock0905.Data
