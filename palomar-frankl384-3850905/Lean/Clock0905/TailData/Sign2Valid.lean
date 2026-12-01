module

public import Clock0905.TailData.Sign2Part00
public import Clock0905.TailData.Sign2Part01
public import Clock0905.TailData.Sign2Part02
public import Clock0905.TailData.Sign2Part03
public import Clock0905.TailData.Sign2Part04
public import Clock0905.TailData.Sign2Part05
public import Clock0905.TailData.Sign2Part06
public import Clock0905.TailData.Sign2Part07
public import Clock0905.TailData.Sign2Part08
public import Clock0905.TailData.Sign2Part09
public import Clock0905.TailData.Sign2Part10
public import Clock0905.TailData.Sign2Part11
public import Clock0905.TailData.Sign2Part12
public import Clock0905.TailData.Sign2Part13
public import Clock0905.TailData.Sign2Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign2Rows : Vector (Subtype (fun i : Fin 233 => signRow sign2 i = true)) 233 := #v[⟨0,sign2Row0⟩,⟨1,sign2Row1⟩,⟨2,sign2Row2⟩,⟨3,sign2Row3⟩,⟨4,sign2Row4⟩,⟨5,sign2Row5⟩,⟨6,sign2Row6⟩,⟨7,sign2Row7⟩,⟨8,sign2Row8⟩,⟨9,sign2Row9⟩,⟨10,sign2Row10⟩,⟨11,sign2Row11⟩,⟨12,sign2Row12⟩,⟨13,sign2Row13⟩,⟨14,sign2Row14⟩,⟨15,sign2Row15⟩,⟨16,sign2Row16⟩,⟨17,sign2Row17⟩,⟨18,sign2Row18⟩,⟨19,sign2Row19⟩,⟨20,sign2Row20⟩,⟨21,sign2Row21⟩,⟨22,sign2Row22⟩,⟨23,sign2Row23⟩,⟨24,sign2Row24⟩,⟨25,sign2Row25⟩,⟨26,sign2Row26⟩,⟨27,sign2Row27⟩,⟨28,sign2Row28⟩,⟨29,sign2Row29⟩,⟨30,sign2Row30⟩,⟨31,sign2Row31⟩,⟨32,sign2Row32⟩,⟨33,sign2Row33⟩,⟨34,sign2Row34⟩,⟨35,sign2Row35⟩,⟨36,sign2Row36⟩,⟨37,sign2Row37⟩,⟨38,sign2Row38⟩,⟨39,sign2Row39⟩,⟨40,sign2Row40⟩,⟨41,sign2Row41⟩,⟨42,sign2Row42⟩,⟨43,sign2Row43⟩,⟨44,sign2Row44⟩,⟨45,sign2Row45⟩,⟨46,sign2Row46⟩,⟨47,sign2Row47⟩,⟨48,sign2Row48⟩,⟨49,sign2Row49⟩,⟨50,sign2Row50⟩,⟨51,sign2Row51⟩,⟨52,sign2Row52⟩,⟨53,sign2Row53⟩,⟨54,sign2Row54⟩,⟨55,sign2Row55⟩,⟨56,sign2Row56⟩,⟨57,sign2Row57⟩,⟨58,sign2Row58⟩,⟨59,sign2Row59⟩,⟨60,sign2Row60⟩,⟨61,sign2Row61⟩,⟨62,sign2Row62⟩,⟨63,sign2Row63⟩,⟨64,sign2Row64⟩,⟨65,sign2Row65⟩,⟨66,sign2Row66⟩,⟨67,sign2Row67⟩,⟨68,sign2Row68⟩,⟨69,sign2Row69⟩,⟨70,sign2Row70⟩,⟨71,sign2Row71⟩,⟨72,sign2Row72⟩,⟨73,sign2Row73⟩,⟨74,sign2Row74⟩,⟨75,sign2Row75⟩,⟨76,sign2Row76⟩,⟨77,sign2Row77⟩,⟨78,sign2Row78⟩,⟨79,sign2Row79⟩,⟨80,sign2Row80⟩,⟨81,sign2Row81⟩,⟨82,sign2Row82⟩,⟨83,sign2Row83⟩,⟨84,sign2Row84⟩,⟨85,sign2Row85⟩,⟨86,sign2Row86⟩,⟨87,sign2Row87⟩,⟨88,sign2Row88⟩,⟨89,sign2Row89⟩,⟨90,sign2Row90⟩,⟨91,sign2Row91⟩,⟨92,sign2Row92⟩,⟨93,sign2Row93⟩,⟨94,sign2Row94⟩,⟨95,sign2Row95⟩,⟨96,sign2Row96⟩,⟨97,sign2Row97⟩,⟨98,sign2Row98⟩,⟨99,sign2Row99⟩,⟨100,sign2Row100⟩,⟨101,sign2Row101⟩,⟨102,sign2Row102⟩,⟨103,sign2Row103⟩,⟨104,sign2Row104⟩,⟨105,sign2Row105⟩,⟨106,sign2Row106⟩,⟨107,sign2Row107⟩,⟨108,sign2Row108⟩,⟨109,sign2Row109⟩,⟨110,sign2Row110⟩,⟨111,sign2Row111⟩,⟨112,sign2Row112⟩,⟨113,sign2Row113⟩,⟨114,sign2Row114⟩,⟨115,sign2Row115⟩,⟨116,sign2Row116⟩,⟨117,sign2Row117⟩,⟨118,sign2Row118⟩,⟨119,sign2Row119⟩,⟨120,sign2Row120⟩,⟨121,sign2Row121⟩,⟨122,sign2Row122⟩,⟨123,sign2Row123⟩,⟨124,sign2Row124⟩,⟨125,sign2Row125⟩,⟨126,sign2Row126⟩,⟨127,sign2Row127⟩,⟨128,sign2Row128⟩,⟨129,sign2Row129⟩,⟨130,sign2Row130⟩,⟨131,sign2Row131⟩,⟨132,sign2Row132⟩,⟨133,sign2Row133⟩,⟨134,sign2Row134⟩,⟨135,sign2Row135⟩,⟨136,sign2Row136⟩,⟨137,sign2Row137⟩,⟨138,sign2Row138⟩,⟨139,sign2Row139⟩,⟨140,sign2Row140⟩,⟨141,sign2Row141⟩,⟨142,sign2Row142⟩,⟨143,sign2Row143⟩,⟨144,sign2Row144⟩,⟨145,sign2Row145⟩,⟨146,sign2Row146⟩,⟨147,sign2Row147⟩,⟨148,sign2Row148⟩,⟨149,sign2Row149⟩,⟨150,sign2Row150⟩,⟨151,sign2Row151⟩,⟨152,sign2Row152⟩,⟨153,sign2Row153⟩,⟨154,sign2Row154⟩,⟨155,sign2Row155⟩,⟨156,sign2Row156⟩,⟨157,sign2Row157⟩,⟨158,sign2Row158⟩,⟨159,sign2Row159⟩,⟨160,sign2Row160⟩,⟨161,sign2Row161⟩,⟨162,sign2Row162⟩,⟨163,sign2Row163⟩,⟨164,sign2Row164⟩,⟨165,sign2Row165⟩,⟨166,sign2Row166⟩,⟨167,sign2Row167⟩,⟨168,sign2Row168⟩,⟨169,sign2Row169⟩,⟨170,sign2Row170⟩,⟨171,sign2Row171⟩,⟨172,sign2Row172⟩,⟨173,sign2Row173⟩,⟨174,sign2Row174⟩,⟨175,sign2Row175⟩,⟨176,sign2Row176⟩,⟨177,sign2Row177⟩,⟨178,sign2Row178⟩,⟨179,sign2Row179⟩,⟨180,sign2Row180⟩,⟨181,sign2Row181⟩,⟨182,sign2Row182⟩,⟨183,sign2Row183⟩,⟨184,sign2Row184⟩,⟨185,sign2Row185⟩,⟨186,sign2Row186⟩,⟨187,sign2Row187⟩,⟨188,sign2Row188⟩,⟨189,sign2Row189⟩,⟨190,sign2Row190⟩,⟨191,sign2Row191⟩,⟨192,sign2Row192⟩,⟨193,sign2Row193⟩,⟨194,sign2Row194⟩,⟨195,sign2Row195⟩,⟨196,sign2Row196⟩,⟨197,sign2Row197⟩,⟨198,sign2Row198⟩,⟨199,sign2Row199⟩,⟨200,sign2Row200⟩,⟨201,sign2Row201⟩,⟨202,sign2Row202⟩,⟨203,sign2Row203⟩,⟨204,sign2Row204⟩,⟨205,sign2Row205⟩,⟨206,sign2Row206⟩,⟨207,sign2Row207⟩,⟨208,sign2Row208⟩,⟨209,sign2Row209⟩,⟨210,sign2Row210⟩,⟨211,sign2Row211⟩,⟨212,sign2Row212⟩,⟨213,sign2Row213⟩,⟨214,sign2Row214⟩,⟨215,sign2Row215⟩,⟨216,sign2Row216⟩,⟨217,sign2Row217⟩,⟨218,sign2Row218⟩,⟨219,sign2Row219⟩,⟨220,sign2Row220⟩,⟨221,sign2Row221⟩,⟨222,sign2Row222⟩,⟨223,sign2Row223⟩,⟨224,sign2Row224⟩,⟨225,sign2Row225⟩,⟨226,sign2Row226⟩,⟨227,sign2Row227⟩,⟨228,sign2Row228⟩,⟨229,sign2Row229⟩,⟨230,sign2Row230⟩,⟨231,sign2Row231⟩,⟨232,sign2Row232⟩]
theorem sign2Valid (i : Fin 233) : signRow sign2 i = true := by
  have ok : ∀ j : Fin 233, (sign2Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign2Rows[i].property

end Frankl.Clock0905.Data
