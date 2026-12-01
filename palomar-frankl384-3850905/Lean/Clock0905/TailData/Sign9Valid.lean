module

public import Clock0905.TailData.Sign9Part00
public import Clock0905.TailData.Sign9Part01
public import Clock0905.TailData.Sign9Part02
public import Clock0905.TailData.Sign9Part03
public import Clock0905.TailData.Sign9Part04
public import Clock0905.TailData.Sign9Part05
public import Clock0905.TailData.Sign9Part06
public import Clock0905.TailData.Sign9Part07
public import Clock0905.TailData.Sign9Part08
public import Clock0905.TailData.Sign9Part09
public import Clock0905.TailData.Sign9Part10
public import Clock0905.TailData.Sign9Part11
public import Clock0905.TailData.Sign9Part12
public import Clock0905.TailData.Sign9Part13
public import Clock0905.TailData.Sign9Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign9Rows : Vector (Subtype (fun i : Fin 233 => signRow sign9 i = true)) 233 := #v[⟨0,sign9Row0⟩,⟨1,sign9Row1⟩,⟨2,sign9Row2⟩,⟨3,sign9Row3⟩,⟨4,sign9Row4⟩,⟨5,sign9Row5⟩,⟨6,sign9Row6⟩,⟨7,sign9Row7⟩,⟨8,sign9Row8⟩,⟨9,sign9Row9⟩,⟨10,sign9Row10⟩,⟨11,sign9Row11⟩,⟨12,sign9Row12⟩,⟨13,sign9Row13⟩,⟨14,sign9Row14⟩,⟨15,sign9Row15⟩,⟨16,sign9Row16⟩,⟨17,sign9Row17⟩,⟨18,sign9Row18⟩,⟨19,sign9Row19⟩,⟨20,sign9Row20⟩,⟨21,sign9Row21⟩,⟨22,sign9Row22⟩,⟨23,sign9Row23⟩,⟨24,sign9Row24⟩,⟨25,sign9Row25⟩,⟨26,sign9Row26⟩,⟨27,sign9Row27⟩,⟨28,sign9Row28⟩,⟨29,sign9Row29⟩,⟨30,sign9Row30⟩,⟨31,sign9Row31⟩,⟨32,sign9Row32⟩,⟨33,sign9Row33⟩,⟨34,sign9Row34⟩,⟨35,sign9Row35⟩,⟨36,sign9Row36⟩,⟨37,sign9Row37⟩,⟨38,sign9Row38⟩,⟨39,sign9Row39⟩,⟨40,sign9Row40⟩,⟨41,sign9Row41⟩,⟨42,sign9Row42⟩,⟨43,sign9Row43⟩,⟨44,sign9Row44⟩,⟨45,sign9Row45⟩,⟨46,sign9Row46⟩,⟨47,sign9Row47⟩,⟨48,sign9Row48⟩,⟨49,sign9Row49⟩,⟨50,sign9Row50⟩,⟨51,sign9Row51⟩,⟨52,sign9Row52⟩,⟨53,sign9Row53⟩,⟨54,sign9Row54⟩,⟨55,sign9Row55⟩,⟨56,sign9Row56⟩,⟨57,sign9Row57⟩,⟨58,sign9Row58⟩,⟨59,sign9Row59⟩,⟨60,sign9Row60⟩,⟨61,sign9Row61⟩,⟨62,sign9Row62⟩,⟨63,sign9Row63⟩,⟨64,sign9Row64⟩,⟨65,sign9Row65⟩,⟨66,sign9Row66⟩,⟨67,sign9Row67⟩,⟨68,sign9Row68⟩,⟨69,sign9Row69⟩,⟨70,sign9Row70⟩,⟨71,sign9Row71⟩,⟨72,sign9Row72⟩,⟨73,sign9Row73⟩,⟨74,sign9Row74⟩,⟨75,sign9Row75⟩,⟨76,sign9Row76⟩,⟨77,sign9Row77⟩,⟨78,sign9Row78⟩,⟨79,sign9Row79⟩,⟨80,sign9Row80⟩,⟨81,sign9Row81⟩,⟨82,sign9Row82⟩,⟨83,sign9Row83⟩,⟨84,sign9Row84⟩,⟨85,sign9Row85⟩,⟨86,sign9Row86⟩,⟨87,sign9Row87⟩,⟨88,sign9Row88⟩,⟨89,sign9Row89⟩,⟨90,sign9Row90⟩,⟨91,sign9Row91⟩,⟨92,sign9Row92⟩,⟨93,sign9Row93⟩,⟨94,sign9Row94⟩,⟨95,sign9Row95⟩,⟨96,sign9Row96⟩,⟨97,sign9Row97⟩,⟨98,sign9Row98⟩,⟨99,sign9Row99⟩,⟨100,sign9Row100⟩,⟨101,sign9Row101⟩,⟨102,sign9Row102⟩,⟨103,sign9Row103⟩,⟨104,sign9Row104⟩,⟨105,sign9Row105⟩,⟨106,sign9Row106⟩,⟨107,sign9Row107⟩,⟨108,sign9Row108⟩,⟨109,sign9Row109⟩,⟨110,sign9Row110⟩,⟨111,sign9Row111⟩,⟨112,sign9Row112⟩,⟨113,sign9Row113⟩,⟨114,sign9Row114⟩,⟨115,sign9Row115⟩,⟨116,sign9Row116⟩,⟨117,sign9Row117⟩,⟨118,sign9Row118⟩,⟨119,sign9Row119⟩,⟨120,sign9Row120⟩,⟨121,sign9Row121⟩,⟨122,sign9Row122⟩,⟨123,sign9Row123⟩,⟨124,sign9Row124⟩,⟨125,sign9Row125⟩,⟨126,sign9Row126⟩,⟨127,sign9Row127⟩,⟨128,sign9Row128⟩,⟨129,sign9Row129⟩,⟨130,sign9Row130⟩,⟨131,sign9Row131⟩,⟨132,sign9Row132⟩,⟨133,sign9Row133⟩,⟨134,sign9Row134⟩,⟨135,sign9Row135⟩,⟨136,sign9Row136⟩,⟨137,sign9Row137⟩,⟨138,sign9Row138⟩,⟨139,sign9Row139⟩,⟨140,sign9Row140⟩,⟨141,sign9Row141⟩,⟨142,sign9Row142⟩,⟨143,sign9Row143⟩,⟨144,sign9Row144⟩,⟨145,sign9Row145⟩,⟨146,sign9Row146⟩,⟨147,sign9Row147⟩,⟨148,sign9Row148⟩,⟨149,sign9Row149⟩,⟨150,sign9Row150⟩,⟨151,sign9Row151⟩,⟨152,sign9Row152⟩,⟨153,sign9Row153⟩,⟨154,sign9Row154⟩,⟨155,sign9Row155⟩,⟨156,sign9Row156⟩,⟨157,sign9Row157⟩,⟨158,sign9Row158⟩,⟨159,sign9Row159⟩,⟨160,sign9Row160⟩,⟨161,sign9Row161⟩,⟨162,sign9Row162⟩,⟨163,sign9Row163⟩,⟨164,sign9Row164⟩,⟨165,sign9Row165⟩,⟨166,sign9Row166⟩,⟨167,sign9Row167⟩,⟨168,sign9Row168⟩,⟨169,sign9Row169⟩,⟨170,sign9Row170⟩,⟨171,sign9Row171⟩,⟨172,sign9Row172⟩,⟨173,sign9Row173⟩,⟨174,sign9Row174⟩,⟨175,sign9Row175⟩,⟨176,sign9Row176⟩,⟨177,sign9Row177⟩,⟨178,sign9Row178⟩,⟨179,sign9Row179⟩,⟨180,sign9Row180⟩,⟨181,sign9Row181⟩,⟨182,sign9Row182⟩,⟨183,sign9Row183⟩,⟨184,sign9Row184⟩,⟨185,sign9Row185⟩,⟨186,sign9Row186⟩,⟨187,sign9Row187⟩,⟨188,sign9Row188⟩,⟨189,sign9Row189⟩,⟨190,sign9Row190⟩,⟨191,sign9Row191⟩,⟨192,sign9Row192⟩,⟨193,sign9Row193⟩,⟨194,sign9Row194⟩,⟨195,sign9Row195⟩,⟨196,sign9Row196⟩,⟨197,sign9Row197⟩,⟨198,sign9Row198⟩,⟨199,sign9Row199⟩,⟨200,sign9Row200⟩,⟨201,sign9Row201⟩,⟨202,sign9Row202⟩,⟨203,sign9Row203⟩,⟨204,sign9Row204⟩,⟨205,sign9Row205⟩,⟨206,sign9Row206⟩,⟨207,sign9Row207⟩,⟨208,sign9Row208⟩,⟨209,sign9Row209⟩,⟨210,sign9Row210⟩,⟨211,sign9Row211⟩,⟨212,sign9Row212⟩,⟨213,sign9Row213⟩,⟨214,sign9Row214⟩,⟨215,sign9Row215⟩,⟨216,sign9Row216⟩,⟨217,sign9Row217⟩,⟨218,sign9Row218⟩,⟨219,sign9Row219⟩,⟨220,sign9Row220⟩,⟨221,sign9Row221⟩,⟨222,sign9Row222⟩,⟨223,sign9Row223⟩,⟨224,sign9Row224⟩,⟨225,sign9Row225⟩,⟨226,sign9Row226⟩,⟨227,sign9Row227⟩,⟨228,sign9Row228⟩,⟨229,sign9Row229⟩,⟨230,sign9Row230⟩,⟨231,sign9Row231⟩,⟨232,sign9Row232⟩]
theorem sign9Valid (i : Fin 233) : signRow sign9 i = true := by
  have ok : ∀ j : Fin 233, (sign9Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign9Rows[i].property

end Frankl.Clock0905.Data
