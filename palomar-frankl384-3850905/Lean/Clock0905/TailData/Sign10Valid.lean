module

public import Clock0905.TailData.Sign10Part00
public import Clock0905.TailData.Sign10Part01
public import Clock0905.TailData.Sign10Part02
public import Clock0905.TailData.Sign10Part03
public import Clock0905.TailData.Sign10Part04
public import Clock0905.TailData.Sign10Part05
public import Clock0905.TailData.Sign10Part06
public import Clock0905.TailData.Sign10Part07
public import Clock0905.TailData.Sign10Part08
public import Clock0905.TailData.Sign10Part09
public import Clock0905.TailData.Sign10Part10
public import Clock0905.TailData.Sign10Part11
public import Clock0905.TailData.Sign10Part12
public import Clock0905.TailData.Sign10Part13
public import Clock0905.TailData.Sign10Part14

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sign10Rows : Vector (Subtype (fun i : Fin 233 => signRow sign10 i = true)) 233 := #v[⟨0,sign10Row0⟩,⟨1,sign10Row1⟩,⟨2,sign10Row2⟩,⟨3,sign10Row3⟩,⟨4,sign10Row4⟩,⟨5,sign10Row5⟩,⟨6,sign10Row6⟩,⟨7,sign10Row7⟩,⟨8,sign10Row8⟩,⟨9,sign10Row9⟩,⟨10,sign10Row10⟩,⟨11,sign10Row11⟩,⟨12,sign10Row12⟩,⟨13,sign10Row13⟩,⟨14,sign10Row14⟩,⟨15,sign10Row15⟩,⟨16,sign10Row16⟩,⟨17,sign10Row17⟩,⟨18,sign10Row18⟩,⟨19,sign10Row19⟩,⟨20,sign10Row20⟩,⟨21,sign10Row21⟩,⟨22,sign10Row22⟩,⟨23,sign10Row23⟩,⟨24,sign10Row24⟩,⟨25,sign10Row25⟩,⟨26,sign10Row26⟩,⟨27,sign10Row27⟩,⟨28,sign10Row28⟩,⟨29,sign10Row29⟩,⟨30,sign10Row30⟩,⟨31,sign10Row31⟩,⟨32,sign10Row32⟩,⟨33,sign10Row33⟩,⟨34,sign10Row34⟩,⟨35,sign10Row35⟩,⟨36,sign10Row36⟩,⟨37,sign10Row37⟩,⟨38,sign10Row38⟩,⟨39,sign10Row39⟩,⟨40,sign10Row40⟩,⟨41,sign10Row41⟩,⟨42,sign10Row42⟩,⟨43,sign10Row43⟩,⟨44,sign10Row44⟩,⟨45,sign10Row45⟩,⟨46,sign10Row46⟩,⟨47,sign10Row47⟩,⟨48,sign10Row48⟩,⟨49,sign10Row49⟩,⟨50,sign10Row50⟩,⟨51,sign10Row51⟩,⟨52,sign10Row52⟩,⟨53,sign10Row53⟩,⟨54,sign10Row54⟩,⟨55,sign10Row55⟩,⟨56,sign10Row56⟩,⟨57,sign10Row57⟩,⟨58,sign10Row58⟩,⟨59,sign10Row59⟩,⟨60,sign10Row60⟩,⟨61,sign10Row61⟩,⟨62,sign10Row62⟩,⟨63,sign10Row63⟩,⟨64,sign10Row64⟩,⟨65,sign10Row65⟩,⟨66,sign10Row66⟩,⟨67,sign10Row67⟩,⟨68,sign10Row68⟩,⟨69,sign10Row69⟩,⟨70,sign10Row70⟩,⟨71,sign10Row71⟩,⟨72,sign10Row72⟩,⟨73,sign10Row73⟩,⟨74,sign10Row74⟩,⟨75,sign10Row75⟩,⟨76,sign10Row76⟩,⟨77,sign10Row77⟩,⟨78,sign10Row78⟩,⟨79,sign10Row79⟩,⟨80,sign10Row80⟩,⟨81,sign10Row81⟩,⟨82,sign10Row82⟩,⟨83,sign10Row83⟩,⟨84,sign10Row84⟩,⟨85,sign10Row85⟩,⟨86,sign10Row86⟩,⟨87,sign10Row87⟩,⟨88,sign10Row88⟩,⟨89,sign10Row89⟩,⟨90,sign10Row90⟩,⟨91,sign10Row91⟩,⟨92,sign10Row92⟩,⟨93,sign10Row93⟩,⟨94,sign10Row94⟩,⟨95,sign10Row95⟩,⟨96,sign10Row96⟩,⟨97,sign10Row97⟩,⟨98,sign10Row98⟩,⟨99,sign10Row99⟩,⟨100,sign10Row100⟩,⟨101,sign10Row101⟩,⟨102,sign10Row102⟩,⟨103,sign10Row103⟩,⟨104,sign10Row104⟩,⟨105,sign10Row105⟩,⟨106,sign10Row106⟩,⟨107,sign10Row107⟩,⟨108,sign10Row108⟩,⟨109,sign10Row109⟩,⟨110,sign10Row110⟩,⟨111,sign10Row111⟩,⟨112,sign10Row112⟩,⟨113,sign10Row113⟩,⟨114,sign10Row114⟩,⟨115,sign10Row115⟩,⟨116,sign10Row116⟩,⟨117,sign10Row117⟩,⟨118,sign10Row118⟩,⟨119,sign10Row119⟩,⟨120,sign10Row120⟩,⟨121,sign10Row121⟩,⟨122,sign10Row122⟩,⟨123,sign10Row123⟩,⟨124,sign10Row124⟩,⟨125,sign10Row125⟩,⟨126,sign10Row126⟩,⟨127,sign10Row127⟩,⟨128,sign10Row128⟩,⟨129,sign10Row129⟩,⟨130,sign10Row130⟩,⟨131,sign10Row131⟩,⟨132,sign10Row132⟩,⟨133,sign10Row133⟩,⟨134,sign10Row134⟩,⟨135,sign10Row135⟩,⟨136,sign10Row136⟩,⟨137,sign10Row137⟩,⟨138,sign10Row138⟩,⟨139,sign10Row139⟩,⟨140,sign10Row140⟩,⟨141,sign10Row141⟩,⟨142,sign10Row142⟩,⟨143,sign10Row143⟩,⟨144,sign10Row144⟩,⟨145,sign10Row145⟩,⟨146,sign10Row146⟩,⟨147,sign10Row147⟩,⟨148,sign10Row148⟩,⟨149,sign10Row149⟩,⟨150,sign10Row150⟩,⟨151,sign10Row151⟩,⟨152,sign10Row152⟩,⟨153,sign10Row153⟩,⟨154,sign10Row154⟩,⟨155,sign10Row155⟩,⟨156,sign10Row156⟩,⟨157,sign10Row157⟩,⟨158,sign10Row158⟩,⟨159,sign10Row159⟩,⟨160,sign10Row160⟩,⟨161,sign10Row161⟩,⟨162,sign10Row162⟩,⟨163,sign10Row163⟩,⟨164,sign10Row164⟩,⟨165,sign10Row165⟩,⟨166,sign10Row166⟩,⟨167,sign10Row167⟩,⟨168,sign10Row168⟩,⟨169,sign10Row169⟩,⟨170,sign10Row170⟩,⟨171,sign10Row171⟩,⟨172,sign10Row172⟩,⟨173,sign10Row173⟩,⟨174,sign10Row174⟩,⟨175,sign10Row175⟩,⟨176,sign10Row176⟩,⟨177,sign10Row177⟩,⟨178,sign10Row178⟩,⟨179,sign10Row179⟩,⟨180,sign10Row180⟩,⟨181,sign10Row181⟩,⟨182,sign10Row182⟩,⟨183,sign10Row183⟩,⟨184,sign10Row184⟩,⟨185,sign10Row185⟩,⟨186,sign10Row186⟩,⟨187,sign10Row187⟩,⟨188,sign10Row188⟩,⟨189,sign10Row189⟩,⟨190,sign10Row190⟩,⟨191,sign10Row191⟩,⟨192,sign10Row192⟩,⟨193,sign10Row193⟩,⟨194,sign10Row194⟩,⟨195,sign10Row195⟩,⟨196,sign10Row196⟩,⟨197,sign10Row197⟩,⟨198,sign10Row198⟩,⟨199,sign10Row199⟩,⟨200,sign10Row200⟩,⟨201,sign10Row201⟩,⟨202,sign10Row202⟩,⟨203,sign10Row203⟩,⟨204,sign10Row204⟩,⟨205,sign10Row205⟩,⟨206,sign10Row206⟩,⟨207,sign10Row207⟩,⟨208,sign10Row208⟩,⟨209,sign10Row209⟩,⟨210,sign10Row210⟩,⟨211,sign10Row211⟩,⟨212,sign10Row212⟩,⟨213,sign10Row213⟩,⟨214,sign10Row214⟩,⟨215,sign10Row215⟩,⟨216,sign10Row216⟩,⟨217,sign10Row217⟩,⟨218,sign10Row218⟩,⟨219,sign10Row219⟩,⟨220,sign10Row220⟩,⟨221,sign10Row221⟩,⟨222,sign10Row222⟩,⟨223,sign10Row223⟩,⟨224,sign10Row224⟩,⟨225,sign10Row225⟩,⟨226,sign10Row226⟩,⟨227,sign10Row227⟩,⟨228,sign10Row228⟩,⟨229,sign10Row229⟩,⟨230,sign10Row230⟩,⟨231,sign10Row231⟩,⟨232,sign10Row232⟩]
theorem sign10Valid (i : Fin 233) : signRow sign10 i = true := by
  have ok : ∀ j : Fin 233, (sign10Rows[j]).val = j := by decide +kernel
  exact ok i ▸ sign10Rows[i].property

end Frankl.Clock0905.Data
