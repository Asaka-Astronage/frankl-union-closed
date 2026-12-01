module

public import Clock0905.TailData.Sign0Part00
public import Clock0905.TailData.Sign0Part01
public import Clock0905.TailData.Sign0Part02
public import Clock0905.TailData.Sign0Part03
public import Clock0905.TailData.Sign0Part04
public import Clock0905.TailData.Sign0Part05
public import Clock0905.TailData.Sign0Part06
public import Clock0905.TailData.Sign0Part07
public import Clock0905.TailData.Sign0Part08
public import Clock0905.TailData.Sign0Part09
public import Clock0905.TailData.Sign0Part10
public import Clock0905.TailData.Sign0Part11
public import Clock0905.TailData.Sign0Part12
public import Clock0905.TailData.Sign0Part13
public import Clock0905.TailData.Sign0Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign0Rows : Vector (Subtype (fun i : Fin 233 => signRow sign0 i = true)) 233 := #v[⟨0,sign0Row0⟩,⟨1,sign0Row1⟩,⟨2,sign0Row2⟩,⟨3,sign0Row3⟩,⟨4,sign0Row4⟩,⟨5,sign0Row5⟩,⟨6,sign0Row6⟩,⟨7,sign0Row7⟩,⟨8,sign0Row8⟩,⟨9,sign0Row9⟩,⟨10,sign0Row10⟩,⟨11,sign0Row11⟩,⟨12,sign0Row12⟩,⟨13,sign0Row13⟩,⟨14,sign0Row14⟩,⟨15,sign0Row15⟩,⟨16,sign0Row16⟩,⟨17,sign0Row17⟩,⟨18,sign0Row18⟩,⟨19,sign0Row19⟩,⟨20,sign0Row20⟩,⟨21,sign0Row21⟩,⟨22,sign0Row22⟩,⟨23,sign0Row23⟩,⟨24,sign0Row24⟩,⟨25,sign0Row25⟩,⟨26,sign0Row26⟩,⟨27,sign0Row27⟩,⟨28,sign0Row28⟩,⟨29,sign0Row29⟩,⟨30,sign0Row30⟩,⟨31,sign0Row31⟩,⟨32,sign0Row32⟩,⟨33,sign0Row33⟩,⟨34,sign0Row34⟩,⟨35,sign0Row35⟩,⟨36,sign0Row36⟩,⟨37,sign0Row37⟩,⟨38,sign0Row38⟩,⟨39,sign0Row39⟩,⟨40,sign0Row40⟩,⟨41,sign0Row41⟩,⟨42,sign0Row42⟩,⟨43,sign0Row43⟩,⟨44,sign0Row44⟩,⟨45,sign0Row45⟩,⟨46,sign0Row46⟩,⟨47,sign0Row47⟩,⟨48,sign0Row48⟩,⟨49,sign0Row49⟩,⟨50,sign0Row50⟩,⟨51,sign0Row51⟩,⟨52,sign0Row52⟩,⟨53,sign0Row53⟩,⟨54,sign0Row54⟩,⟨55,sign0Row55⟩,⟨56,sign0Row56⟩,⟨57,sign0Row57⟩,⟨58,sign0Row58⟩,⟨59,sign0Row59⟩,⟨60,sign0Row60⟩,⟨61,sign0Row61⟩,⟨62,sign0Row62⟩,⟨63,sign0Row63⟩,⟨64,sign0Row64⟩,⟨65,sign0Row65⟩,⟨66,sign0Row66⟩,⟨67,sign0Row67⟩,⟨68,sign0Row68⟩,⟨69,sign0Row69⟩,⟨70,sign0Row70⟩,⟨71,sign0Row71⟩,⟨72,sign0Row72⟩,⟨73,sign0Row73⟩,⟨74,sign0Row74⟩,⟨75,sign0Row75⟩,⟨76,sign0Row76⟩,⟨77,sign0Row77⟩,⟨78,sign0Row78⟩,⟨79,sign0Row79⟩,⟨80,sign0Row80⟩,⟨81,sign0Row81⟩,⟨82,sign0Row82⟩,⟨83,sign0Row83⟩,⟨84,sign0Row84⟩,⟨85,sign0Row85⟩,⟨86,sign0Row86⟩,⟨87,sign0Row87⟩,⟨88,sign0Row88⟩,⟨89,sign0Row89⟩,⟨90,sign0Row90⟩,⟨91,sign0Row91⟩,⟨92,sign0Row92⟩,⟨93,sign0Row93⟩,⟨94,sign0Row94⟩,⟨95,sign0Row95⟩,⟨96,sign0Row96⟩,⟨97,sign0Row97⟩,⟨98,sign0Row98⟩,⟨99,sign0Row99⟩,⟨100,sign0Row100⟩,⟨101,sign0Row101⟩,⟨102,sign0Row102⟩,⟨103,sign0Row103⟩,⟨104,sign0Row104⟩,⟨105,sign0Row105⟩,⟨106,sign0Row106⟩,⟨107,sign0Row107⟩,⟨108,sign0Row108⟩,⟨109,sign0Row109⟩,⟨110,sign0Row110⟩,⟨111,sign0Row111⟩,⟨112,sign0Row112⟩,⟨113,sign0Row113⟩,⟨114,sign0Row114⟩,⟨115,sign0Row115⟩,⟨116,sign0Row116⟩,⟨117,sign0Row117⟩,⟨118,sign0Row118⟩,⟨119,sign0Row119⟩,⟨120,sign0Row120⟩,⟨121,sign0Row121⟩,⟨122,sign0Row122⟩,⟨123,sign0Row123⟩,⟨124,sign0Row124⟩,⟨125,sign0Row125⟩,⟨126,sign0Row126⟩,⟨127,sign0Row127⟩,⟨128,sign0Row128⟩,⟨129,sign0Row129⟩,⟨130,sign0Row130⟩,⟨131,sign0Row131⟩,⟨132,sign0Row132⟩,⟨133,sign0Row133⟩,⟨134,sign0Row134⟩,⟨135,sign0Row135⟩,⟨136,sign0Row136⟩,⟨137,sign0Row137⟩,⟨138,sign0Row138⟩,⟨139,sign0Row139⟩,⟨140,sign0Row140⟩,⟨141,sign0Row141⟩,⟨142,sign0Row142⟩,⟨143,sign0Row143⟩,⟨144,sign0Row144⟩,⟨145,sign0Row145⟩,⟨146,sign0Row146⟩,⟨147,sign0Row147⟩,⟨148,sign0Row148⟩,⟨149,sign0Row149⟩,⟨150,sign0Row150⟩,⟨151,sign0Row151⟩,⟨152,sign0Row152⟩,⟨153,sign0Row153⟩,⟨154,sign0Row154⟩,⟨155,sign0Row155⟩,⟨156,sign0Row156⟩,⟨157,sign0Row157⟩,⟨158,sign0Row158⟩,⟨159,sign0Row159⟩,⟨160,sign0Row160⟩,⟨161,sign0Row161⟩,⟨162,sign0Row162⟩,⟨163,sign0Row163⟩,⟨164,sign0Row164⟩,⟨165,sign0Row165⟩,⟨166,sign0Row166⟩,⟨167,sign0Row167⟩,⟨168,sign0Row168⟩,⟨169,sign0Row169⟩,⟨170,sign0Row170⟩,⟨171,sign0Row171⟩,⟨172,sign0Row172⟩,⟨173,sign0Row173⟩,⟨174,sign0Row174⟩,⟨175,sign0Row175⟩,⟨176,sign0Row176⟩,⟨177,sign0Row177⟩,⟨178,sign0Row178⟩,⟨179,sign0Row179⟩,⟨180,sign0Row180⟩,⟨181,sign0Row181⟩,⟨182,sign0Row182⟩,⟨183,sign0Row183⟩,⟨184,sign0Row184⟩,⟨185,sign0Row185⟩,⟨186,sign0Row186⟩,⟨187,sign0Row187⟩,⟨188,sign0Row188⟩,⟨189,sign0Row189⟩,⟨190,sign0Row190⟩,⟨191,sign0Row191⟩,⟨192,sign0Row192⟩,⟨193,sign0Row193⟩,⟨194,sign0Row194⟩,⟨195,sign0Row195⟩,⟨196,sign0Row196⟩,⟨197,sign0Row197⟩,⟨198,sign0Row198⟩,⟨199,sign0Row199⟩,⟨200,sign0Row200⟩,⟨201,sign0Row201⟩,⟨202,sign0Row202⟩,⟨203,sign0Row203⟩,⟨204,sign0Row204⟩,⟨205,sign0Row205⟩,⟨206,sign0Row206⟩,⟨207,sign0Row207⟩,⟨208,sign0Row208⟩,⟨209,sign0Row209⟩,⟨210,sign0Row210⟩,⟨211,sign0Row211⟩,⟨212,sign0Row212⟩,⟨213,sign0Row213⟩,⟨214,sign0Row214⟩,⟨215,sign0Row215⟩,⟨216,sign0Row216⟩,⟨217,sign0Row217⟩,⟨218,sign0Row218⟩,⟨219,sign0Row219⟩,⟨220,sign0Row220⟩,⟨221,sign0Row221⟩,⟨222,sign0Row222⟩,⟨223,sign0Row223⟩,⟨224,sign0Row224⟩,⟨225,sign0Row225⟩,⟨226,sign0Row226⟩,⟨227,sign0Row227⟩,⟨228,sign0Row228⟩,⟨229,sign0Row229⟩,⟨230,sign0Row230⟩,⟨231,sign0Row231⟩,⟨232,sign0Row232⟩]
theorem sign0Valid (i : Fin 233) : signRow sign0 i = true := by
  have ok : ∀ j : Fin 233, (sign0Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign0Rows[i].property

end Frankl.Clock0905.Data
