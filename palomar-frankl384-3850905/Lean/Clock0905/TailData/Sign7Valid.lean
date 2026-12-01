module

public import Clock0905.TailData.Sign7Part00
public import Clock0905.TailData.Sign7Part01
public import Clock0905.TailData.Sign7Part02
public import Clock0905.TailData.Sign7Part03
public import Clock0905.TailData.Sign7Part04
public import Clock0905.TailData.Sign7Part05
public import Clock0905.TailData.Sign7Part06
public import Clock0905.TailData.Sign7Part07
public import Clock0905.TailData.Sign7Part08
public import Clock0905.TailData.Sign7Part09
public import Clock0905.TailData.Sign7Part10
public import Clock0905.TailData.Sign7Part11
public import Clock0905.TailData.Sign7Part12
public import Clock0905.TailData.Sign7Part13
public import Clock0905.TailData.Sign7Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign7Rows : Vector (Subtype (fun i : Fin 233 => signRow sign7 i = true)) 233 := #v[⟨0,sign7Row0⟩,⟨1,sign7Row1⟩,⟨2,sign7Row2⟩,⟨3,sign7Row3⟩,⟨4,sign7Row4⟩,⟨5,sign7Row5⟩,⟨6,sign7Row6⟩,⟨7,sign7Row7⟩,⟨8,sign7Row8⟩,⟨9,sign7Row9⟩,⟨10,sign7Row10⟩,⟨11,sign7Row11⟩,⟨12,sign7Row12⟩,⟨13,sign7Row13⟩,⟨14,sign7Row14⟩,⟨15,sign7Row15⟩,⟨16,sign7Row16⟩,⟨17,sign7Row17⟩,⟨18,sign7Row18⟩,⟨19,sign7Row19⟩,⟨20,sign7Row20⟩,⟨21,sign7Row21⟩,⟨22,sign7Row22⟩,⟨23,sign7Row23⟩,⟨24,sign7Row24⟩,⟨25,sign7Row25⟩,⟨26,sign7Row26⟩,⟨27,sign7Row27⟩,⟨28,sign7Row28⟩,⟨29,sign7Row29⟩,⟨30,sign7Row30⟩,⟨31,sign7Row31⟩,⟨32,sign7Row32⟩,⟨33,sign7Row33⟩,⟨34,sign7Row34⟩,⟨35,sign7Row35⟩,⟨36,sign7Row36⟩,⟨37,sign7Row37⟩,⟨38,sign7Row38⟩,⟨39,sign7Row39⟩,⟨40,sign7Row40⟩,⟨41,sign7Row41⟩,⟨42,sign7Row42⟩,⟨43,sign7Row43⟩,⟨44,sign7Row44⟩,⟨45,sign7Row45⟩,⟨46,sign7Row46⟩,⟨47,sign7Row47⟩,⟨48,sign7Row48⟩,⟨49,sign7Row49⟩,⟨50,sign7Row50⟩,⟨51,sign7Row51⟩,⟨52,sign7Row52⟩,⟨53,sign7Row53⟩,⟨54,sign7Row54⟩,⟨55,sign7Row55⟩,⟨56,sign7Row56⟩,⟨57,sign7Row57⟩,⟨58,sign7Row58⟩,⟨59,sign7Row59⟩,⟨60,sign7Row60⟩,⟨61,sign7Row61⟩,⟨62,sign7Row62⟩,⟨63,sign7Row63⟩,⟨64,sign7Row64⟩,⟨65,sign7Row65⟩,⟨66,sign7Row66⟩,⟨67,sign7Row67⟩,⟨68,sign7Row68⟩,⟨69,sign7Row69⟩,⟨70,sign7Row70⟩,⟨71,sign7Row71⟩,⟨72,sign7Row72⟩,⟨73,sign7Row73⟩,⟨74,sign7Row74⟩,⟨75,sign7Row75⟩,⟨76,sign7Row76⟩,⟨77,sign7Row77⟩,⟨78,sign7Row78⟩,⟨79,sign7Row79⟩,⟨80,sign7Row80⟩,⟨81,sign7Row81⟩,⟨82,sign7Row82⟩,⟨83,sign7Row83⟩,⟨84,sign7Row84⟩,⟨85,sign7Row85⟩,⟨86,sign7Row86⟩,⟨87,sign7Row87⟩,⟨88,sign7Row88⟩,⟨89,sign7Row89⟩,⟨90,sign7Row90⟩,⟨91,sign7Row91⟩,⟨92,sign7Row92⟩,⟨93,sign7Row93⟩,⟨94,sign7Row94⟩,⟨95,sign7Row95⟩,⟨96,sign7Row96⟩,⟨97,sign7Row97⟩,⟨98,sign7Row98⟩,⟨99,sign7Row99⟩,⟨100,sign7Row100⟩,⟨101,sign7Row101⟩,⟨102,sign7Row102⟩,⟨103,sign7Row103⟩,⟨104,sign7Row104⟩,⟨105,sign7Row105⟩,⟨106,sign7Row106⟩,⟨107,sign7Row107⟩,⟨108,sign7Row108⟩,⟨109,sign7Row109⟩,⟨110,sign7Row110⟩,⟨111,sign7Row111⟩,⟨112,sign7Row112⟩,⟨113,sign7Row113⟩,⟨114,sign7Row114⟩,⟨115,sign7Row115⟩,⟨116,sign7Row116⟩,⟨117,sign7Row117⟩,⟨118,sign7Row118⟩,⟨119,sign7Row119⟩,⟨120,sign7Row120⟩,⟨121,sign7Row121⟩,⟨122,sign7Row122⟩,⟨123,sign7Row123⟩,⟨124,sign7Row124⟩,⟨125,sign7Row125⟩,⟨126,sign7Row126⟩,⟨127,sign7Row127⟩,⟨128,sign7Row128⟩,⟨129,sign7Row129⟩,⟨130,sign7Row130⟩,⟨131,sign7Row131⟩,⟨132,sign7Row132⟩,⟨133,sign7Row133⟩,⟨134,sign7Row134⟩,⟨135,sign7Row135⟩,⟨136,sign7Row136⟩,⟨137,sign7Row137⟩,⟨138,sign7Row138⟩,⟨139,sign7Row139⟩,⟨140,sign7Row140⟩,⟨141,sign7Row141⟩,⟨142,sign7Row142⟩,⟨143,sign7Row143⟩,⟨144,sign7Row144⟩,⟨145,sign7Row145⟩,⟨146,sign7Row146⟩,⟨147,sign7Row147⟩,⟨148,sign7Row148⟩,⟨149,sign7Row149⟩,⟨150,sign7Row150⟩,⟨151,sign7Row151⟩,⟨152,sign7Row152⟩,⟨153,sign7Row153⟩,⟨154,sign7Row154⟩,⟨155,sign7Row155⟩,⟨156,sign7Row156⟩,⟨157,sign7Row157⟩,⟨158,sign7Row158⟩,⟨159,sign7Row159⟩,⟨160,sign7Row160⟩,⟨161,sign7Row161⟩,⟨162,sign7Row162⟩,⟨163,sign7Row163⟩,⟨164,sign7Row164⟩,⟨165,sign7Row165⟩,⟨166,sign7Row166⟩,⟨167,sign7Row167⟩,⟨168,sign7Row168⟩,⟨169,sign7Row169⟩,⟨170,sign7Row170⟩,⟨171,sign7Row171⟩,⟨172,sign7Row172⟩,⟨173,sign7Row173⟩,⟨174,sign7Row174⟩,⟨175,sign7Row175⟩,⟨176,sign7Row176⟩,⟨177,sign7Row177⟩,⟨178,sign7Row178⟩,⟨179,sign7Row179⟩,⟨180,sign7Row180⟩,⟨181,sign7Row181⟩,⟨182,sign7Row182⟩,⟨183,sign7Row183⟩,⟨184,sign7Row184⟩,⟨185,sign7Row185⟩,⟨186,sign7Row186⟩,⟨187,sign7Row187⟩,⟨188,sign7Row188⟩,⟨189,sign7Row189⟩,⟨190,sign7Row190⟩,⟨191,sign7Row191⟩,⟨192,sign7Row192⟩,⟨193,sign7Row193⟩,⟨194,sign7Row194⟩,⟨195,sign7Row195⟩,⟨196,sign7Row196⟩,⟨197,sign7Row197⟩,⟨198,sign7Row198⟩,⟨199,sign7Row199⟩,⟨200,sign7Row200⟩,⟨201,sign7Row201⟩,⟨202,sign7Row202⟩,⟨203,sign7Row203⟩,⟨204,sign7Row204⟩,⟨205,sign7Row205⟩,⟨206,sign7Row206⟩,⟨207,sign7Row207⟩,⟨208,sign7Row208⟩,⟨209,sign7Row209⟩,⟨210,sign7Row210⟩,⟨211,sign7Row211⟩,⟨212,sign7Row212⟩,⟨213,sign7Row213⟩,⟨214,sign7Row214⟩,⟨215,sign7Row215⟩,⟨216,sign7Row216⟩,⟨217,sign7Row217⟩,⟨218,sign7Row218⟩,⟨219,sign7Row219⟩,⟨220,sign7Row220⟩,⟨221,sign7Row221⟩,⟨222,sign7Row222⟩,⟨223,sign7Row223⟩,⟨224,sign7Row224⟩,⟨225,sign7Row225⟩,⟨226,sign7Row226⟩,⟨227,sign7Row227⟩,⟨228,sign7Row228⟩,⟨229,sign7Row229⟩,⟨230,sign7Row230⟩,⟨231,sign7Row231⟩,⟨232,sign7Row232⟩]
theorem sign7Valid (i : Fin 233) : signRow sign7 i = true := by
  have ok : ∀ j : Fin 233, (sign7Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign7Rows[i].property

end Frankl.Clock0905.Data
