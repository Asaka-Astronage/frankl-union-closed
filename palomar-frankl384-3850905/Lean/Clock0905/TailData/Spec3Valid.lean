module

public import Clock0905.TailData.Spec3Part00
public import Clock0905.TailData.Spec3Part01
public import Clock0905.TailData.Spec3Part02
public import Clock0905.TailData.Spec3Part03
public import Clock0905.TailData.Spec3Part04
public import Clock0905.TailData.Spec3Part05
public import Clock0905.TailData.Spec3Part06
public import Clock0905.TailData.Spec3Part07
public import Clock0905.TailData.Spec3Part08
public import Clock0905.TailData.Spec3Part09
public import Clock0905.TailData.Spec3Part10
public import Clock0905.TailData.Spec3Part11
public import Clock0905.TailData.Spec3Part12
public import Clock0905.TailData.Spec3Part13
public import Clock0905.TailData.Spec3Part14
public import Clock0905.TailData.Spec3Part15
public import Clock0905.TailData.Spec3Part16
public import Clock0905.TailData.Spec3Part17
public import Clock0905.TailData.Spec3Part18
public import Clock0905.TailData.Spec3Part19

@[expose] public section

namespace Clock0905Private.TailData.Spec3Valid
end Clock0905Private.TailData.Spec3Valid
open Clock0905Private.TailData.Spec3Valid

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def _root_.Clock0905Private.TailData.Spec3Valid.certified : Vector (Subtype (fun i : Fin 233 => spectralRow spec3 i = true)) 233 := #v[⟨0,spec3Row0⟩,⟨1,spec3Row1⟩,⟨2,spec3Row2⟩,⟨3,spec3Row3⟩,⟨4,spec3Row4⟩,⟨5,spec3Row5⟩,⟨6,spec3Row6⟩,⟨7,spec3Row7⟩,⟨8,spec3Row8⟩,⟨9,spec3Row9⟩,⟨10,spec3Row10⟩,⟨11,spec3Row11⟩,⟨12,spec3Row12⟩,⟨13,spec3Row13⟩,⟨14,spec3Row14⟩,⟨15,spec3Row15⟩,⟨16,spec3Row16⟩,⟨17,spec3Row17⟩,⟨18,spec3Row18⟩,⟨19,spec3Row19⟩,⟨20,spec3Row20⟩,⟨21,spec3Row21⟩,⟨22,spec3Row22⟩,⟨23,spec3Row23⟩,⟨24,spec3Row24⟩,⟨25,spec3Row25⟩,⟨26,spec3Row26⟩,⟨27,spec3Row27⟩,⟨28,spec3Row28⟩,⟨29,spec3Row29⟩,⟨30,spec3Row30⟩,⟨31,spec3Row31⟩,⟨32,spec3Row32⟩,⟨33,spec3Row33⟩,⟨34,spec3Row34⟩,⟨35,spec3Row35⟩,⟨36,spec3Row36⟩,⟨37,spec3Row37⟩,⟨38,spec3Row38⟩,⟨39,spec3Row39⟩,⟨40,spec3Row40⟩,⟨41,spec3Row41⟩,⟨42,spec3Row42⟩,⟨43,spec3Row43⟩,⟨44,spec3Row44⟩,⟨45,spec3Row45⟩,⟨46,spec3Row46⟩,⟨47,spec3Row47⟩,⟨48,spec3Row48⟩,⟨49,spec3Row49⟩,⟨50,spec3Row50⟩,⟨51,spec3Row51⟩,⟨52,spec3Row52⟩,⟨53,spec3Row53⟩,⟨54,spec3Row54⟩,⟨55,spec3Row55⟩,⟨56,spec3Row56⟩,⟨57,spec3Row57⟩,⟨58,spec3Row58⟩,⟨59,spec3Row59⟩,⟨60,spec3Row60⟩,⟨61,spec3Row61⟩,⟨62,spec3Row62⟩,⟨63,spec3Row63⟩,⟨64,spec3Row64⟩,⟨65,spec3Row65⟩,⟨66,spec3Row66⟩,⟨67,spec3Row67⟩,⟨68,spec3Row68⟩,⟨69,spec3Row69⟩,⟨70,spec3Row70⟩,⟨71,spec3Row71⟩,⟨72,spec3Row72⟩,⟨73,spec3Row73⟩,⟨74,spec3Row74⟩,⟨75,spec3Row75⟩,⟨76,spec3Row76⟩,⟨77,spec3Row77⟩,⟨78,spec3Row78⟩,⟨79,spec3Row79⟩,⟨80,spec3Row80⟩,⟨81,spec3Row81⟩,⟨82,spec3Row82⟩,⟨83,spec3Row83⟩,⟨84,spec3Row84⟩,⟨85,spec3Row85⟩,⟨86,spec3Row86⟩,⟨87,spec3Row87⟩,⟨88,spec3Row88⟩,⟨89,spec3Row89⟩,⟨90,spec3Row90⟩,⟨91,spec3Row91⟩,⟨92,spec3Row92⟩,⟨93,spec3Row93⟩,⟨94,spec3Row94⟩,⟨95,spec3Row95⟩,⟨96,spec3Row96⟩,⟨97,spec3Row97⟩,⟨98,spec3Row98⟩,⟨99,spec3Row99⟩,⟨100,spec3Row100⟩,⟨101,spec3Row101⟩,⟨102,spec3Row102⟩,⟨103,spec3Row103⟩,⟨104,spec3Row104⟩,⟨105,spec3Row105⟩,⟨106,spec3Row106⟩,⟨107,spec3Row107⟩,⟨108,spec3Row108⟩,⟨109,spec3Row109⟩,⟨110,spec3Row110⟩,⟨111,spec3Row111⟩,⟨112,spec3Row112⟩,⟨113,spec3Row113⟩,⟨114,spec3Row114⟩,⟨115,spec3Row115⟩,⟨116,spec3Row116⟩,⟨117,spec3Row117⟩,⟨118,spec3Row118⟩,⟨119,spec3Row119⟩,⟨120,spec3Row120⟩,⟨121,spec3Row121⟩,⟨122,spec3Row122⟩,⟨123,spec3Row123⟩,⟨124,spec3Row124⟩,⟨125,spec3Row125⟩,⟨126,spec3Row126⟩,⟨127,spec3Row127⟩,⟨128,spec3Row128⟩,⟨129,spec3Row129⟩,⟨130,spec3Row130⟩,⟨131,spec3Row131⟩,⟨132,spec3Row132⟩,⟨133,spec3Row133⟩,⟨134,spec3Row134⟩,⟨135,spec3Row135⟩,⟨136,spec3Row136⟩,⟨137,spec3Row137⟩,⟨138,spec3Row138⟩,⟨139,spec3Row139⟩,⟨140,spec3Row140⟩,⟨141,spec3Row141⟩,⟨142,spec3Row142⟩,⟨143,spec3Row143⟩,⟨144,spec3Row144⟩,⟨145,spec3Row145⟩,⟨146,spec3Row146⟩,⟨147,spec3Row147⟩,⟨148,spec3Row148⟩,⟨149,spec3Row149⟩,⟨150,spec3Row150⟩,⟨151,spec3Row151⟩,⟨152,spec3Row152⟩,⟨153,spec3Row153⟩,⟨154,spec3Row154⟩,⟨155,spec3Row155⟩,⟨156,spec3Row156⟩,⟨157,spec3Row157⟩,⟨158,spec3Row158⟩,⟨159,spec3Row159⟩,⟨160,spec3Row160⟩,⟨161,spec3Row161⟩,⟨162,spec3Row162⟩,⟨163,spec3Row163⟩,⟨164,spec3Row164⟩,⟨165,spec3Row165⟩,⟨166,spec3Row166⟩,⟨167,spec3Row167⟩,⟨168,spec3Row168⟩,⟨169,spec3Row169⟩,⟨170,spec3Row170⟩,⟨171,spec3Row171⟩,⟨172,spec3Row172⟩,⟨173,spec3Row173⟩,⟨174,spec3Row174⟩,⟨175,spec3Row175⟩,⟨176,spec3Row176⟩,⟨177,spec3Row177⟩,⟨178,spec3Row178⟩,⟨179,spec3Row179⟩,⟨180,spec3Row180⟩,⟨181,spec3Row181⟩,⟨182,spec3Row182⟩,⟨183,spec3Row183⟩,⟨184,spec3Row184⟩,⟨185,spec3Row185⟩,⟨186,spec3Row186⟩,⟨187,spec3Row187⟩,⟨188,spec3Row188⟩,⟨189,spec3Row189⟩,⟨190,spec3Row190⟩,⟨191,spec3Row191⟩,⟨192,spec3Row192⟩,⟨193,spec3Row193⟩,⟨194,spec3Row194⟩,⟨195,spec3Row195⟩,⟨196,spec3Row196⟩,⟨197,spec3Row197⟩,⟨198,spec3Row198⟩,⟨199,spec3Row199⟩,⟨200,spec3Row200⟩,⟨201,spec3Row201⟩,⟨202,spec3Row202⟩,⟨203,spec3Row203⟩,⟨204,spec3Row204⟩,⟨205,spec3Row205⟩,⟨206,spec3Row206⟩,⟨207,spec3Row207⟩,⟨208,spec3Row208⟩,⟨209,spec3Row209⟩,⟨210,spec3Row210⟩,⟨211,spec3Row211⟩,⟨212,spec3Row212⟩,⟨213,spec3Row213⟩,⟨214,spec3Row214⟩,⟨215,spec3Row215⟩,⟨216,spec3Row216⟩,⟨217,spec3Row217⟩,⟨218,spec3Row218⟩,⟨219,spec3Row219⟩,⟨220,spec3Row220⟩,⟨221,spec3Row221⟩,⟨222,spec3Row222⟩,⟨223,spec3Row223⟩,⟨224,spec3Row224⟩,⟨225,spec3Row225⟩,⟨226,spec3Row226⟩,⟨227,spec3Row227⟩,⟨228,spec3Row228⟩,⟨229,spec3Row229⟩,⟨230,spec3Row230⟩,⟨231,spec3Row231⟩,⟨232,spec3Row232⟩]
theorem spec3Valid (i : Fin 233) : spectralRow spec3 i = true := by
  have ok : ∀ j : Fin 233, certified[j].val = j := by decide +kernel
  exact ok i ▸ certified[i].property

end Frankl.Clock0905.Data
