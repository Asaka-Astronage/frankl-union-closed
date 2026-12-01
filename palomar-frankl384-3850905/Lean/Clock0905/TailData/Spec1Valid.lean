module

public import Clock0905.TailData.Spec1Part00
public import Clock0905.TailData.Spec1Part01
public import Clock0905.TailData.Spec1Part02
public import Clock0905.TailData.Spec1Part03
public import Clock0905.TailData.Spec1Part04
public import Clock0905.TailData.Spec1Part05
public import Clock0905.TailData.Spec1Part06
public import Clock0905.TailData.Spec1Part07
public import Clock0905.TailData.Spec1Part08
public import Clock0905.TailData.Spec1Part09
public import Clock0905.TailData.Spec1Part10
public import Clock0905.TailData.Spec1Part11
public import Clock0905.TailData.Spec1Part12
public import Clock0905.TailData.Spec1Part13
public import Clock0905.TailData.Spec1Part14
public import Clock0905.TailData.Spec1Part15
public import Clock0905.TailData.Spec1Part16
public import Clock0905.TailData.Spec1Part17
public import Clock0905.TailData.Spec1Part18
public import Clock0905.TailData.Spec1Part19

@[expose] public section

namespace Clock0905Private.TailData.Spec1Valid
end Clock0905Private.TailData.Spec1Valid
open Clock0905Private.TailData.Spec1Valid

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def _root_.Clock0905Private.TailData.Spec1Valid.certified : Vector (Subtype (fun i : Fin 233 => spectralRow spec1 i = true)) 233 := #v[⟨0,spec1Row0⟩,⟨1,spec1Row1⟩,⟨2,spec1Row2⟩,⟨3,spec1Row3⟩,⟨4,spec1Row4⟩,⟨5,spec1Row5⟩,⟨6,spec1Row6⟩,⟨7,spec1Row7⟩,⟨8,spec1Row8⟩,⟨9,spec1Row9⟩,⟨10,spec1Row10⟩,⟨11,spec1Row11⟩,⟨12,spec1Row12⟩,⟨13,spec1Row13⟩,⟨14,spec1Row14⟩,⟨15,spec1Row15⟩,⟨16,spec1Row16⟩,⟨17,spec1Row17⟩,⟨18,spec1Row18⟩,⟨19,spec1Row19⟩,⟨20,spec1Row20⟩,⟨21,spec1Row21⟩,⟨22,spec1Row22⟩,⟨23,spec1Row23⟩,⟨24,spec1Row24⟩,⟨25,spec1Row25⟩,⟨26,spec1Row26⟩,⟨27,spec1Row27⟩,⟨28,spec1Row28⟩,⟨29,spec1Row29⟩,⟨30,spec1Row30⟩,⟨31,spec1Row31⟩,⟨32,spec1Row32⟩,⟨33,spec1Row33⟩,⟨34,spec1Row34⟩,⟨35,spec1Row35⟩,⟨36,spec1Row36⟩,⟨37,spec1Row37⟩,⟨38,spec1Row38⟩,⟨39,spec1Row39⟩,⟨40,spec1Row40⟩,⟨41,spec1Row41⟩,⟨42,spec1Row42⟩,⟨43,spec1Row43⟩,⟨44,spec1Row44⟩,⟨45,spec1Row45⟩,⟨46,spec1Row46⟩,⟨47,spec1Row47⟩,⟨48,spec1Row48⟩,⟨49,spec1Row49⟩,⟨50,spec1Row50⟩,⟨51,spec1Row51⟩,⟨52,spec1Row52⟩,⟨53,spec1Row53⟩,⟨54,spec1Row54⟩,⟨55,spec1Row55⟩,⟨56,spec1Row56⟩,⟨57,spec1Row57⟩,⟨58,spec1Row58⟩,⟨59,spec1Row59⟩,⟨60,spec1Row60⟩,⟨61,spec1Row61⟩,⟨62,spec1Row62⟩,⟨63,spec1Row63⟩,⟨64,spec1Row64⟩,⟨65,spec1Row65⟩,⟨66,spec1Row66⟩,⟨67,spec1Row67⟩,⟨68,spec1Row68⟩,⟨69,spec1Row69⟩,⟨70,spec1Row70⟩,⟨71,spec1Row71⟩,⟨72,spec1Row72⟩,⟨73,spec1Row73⟩,⟨74,spec1Row74⟩,⟨75,spec1Row75⟩,⟨76,spec1Row76⟩,⟨77,spec1Row77⟩,⟨78,spec1Row78⟩,⟨79,spec1Row79⟩,⟨80,spec1Row80⟩,⟨81,spec1Row81⟩,⟨82,spec1Row82⟩,⟨83,spec1Row83⟩,⟨84,spec1Row84⟩,⟨85,spec1Row85⟩,⟨86,spec1Row86⟩,⟨87,spec1Row87⟩,⟨88,spec1Row88⟩,⟨89,spec1Row89⟩,⟨90,spec1Row90⟩,⟨91,spec1Row91⟩,⟨92,spec1Row92⟩,⟨93,spec1Row93⟩,⟨94,spec1Row94⟩,⟨95,spec1Row95⟩,⟨96,spec1Row96⟩,⟨97,spec1Row97⟩,⟨98,spec1Row98⟩,⟨99,spec1Row99⟩,⟨100,spec1Row100⟩,⟨101,spec1Row101⟩,⟨102,spec1Row102⟩,⟨103,spec1Row103⟩,⟨104,spec1Row104⟩,⟨105,spec1Row105⟩,⟨106,spec1Row106⟩,⟨107,spec1Row107⟩,⟨108,spec1Row108⟩,⟨109,spec1Row109⟩,⟨110,spec1Row110⟩,⟨111,spec1Row111⟩,⟨112,spec1Row112⟩,⟨113,spec1Row113⟩,⟨114,spec1Row114⟩,⟨115,spec1Row115⟩,⟨116,spec1Row116⟩,⟨117,spec1Row117⟩,⟨118,spec1Row118⟩,⟨119,spec1Row119⟩,⟨120,spec1Row120⟩,⟨121,spec1Row121⟩,⟨122,spec1Row122⟩,⟨123,spec1Row123⟩,⟨124,spec1Row124⟩,⟨125,spec1Row125⟩,⟨126,spec1Row126⟩,⟨127,spec1Row127⟩,⟨128,spec1Row128⟩,⟨129,spec1Row129⟩,⟨130,spec1Row130⟩,⟨131,spec1Row131⟩,⟨132,spec1Row132⟩,⟨133,spec1Row133⟩,⟨134,spec1Row134⟩,⟨135,spec1Row135⟩,⟨136,spec1Row136⟩,⟨137,spec1Row137⟩,⟨138,spec1Row138⟩,⟨139,spec1Row139⟩,⟨140,spec1Row140⟩,⟨141,spec1Row141⟩,⟨142,spec1Row142⟩,⟨143,spec1Row143⟩,⟨144,spec1Row144⟩,⟨145,spec1Row145⟩,⟨146,spec1Row146⟩,⟨147,spec1Row147⟩,⟨148,spec1Row148⟩,⟨149,spec1Row149⟩,⟨150,spec1Row150⟩,⟨151,spec1Row151⟩,⟨152,spec1Row152⟩,⟨153,spec1Row153⟩,⟨154,spec1Row154⟩,⟨155,spec1Row155⟩,⟨156,spec1Row156⟩,⟨157,spec1Row157⟩,⟨158,spec1Row158⟩,⟨159,spec1Row159⟩,⟨160,spec1Row160⟩,⟨161,spec1Row161⟩,⟨162,spec1Row162⟩,⟨163,spec1Row163⟩,⟨164,spec1Row164⟩,⟨165,spec1Row165⟩,⟨166,spec1Row166⟩,⟨167,spec1Row167⟩,⟨168,spec1Row168⟩,⟨169,spec1Row169⟩,⟨170,spec1Row170⟩,⟨171,spec1Row171⟩,⟨172,spec1Row172⟩,⟨173,spec1Row173⟩,⟨174,spec1Row174⟩,⟨175,spec1Row175⟩,⟨176,spec1Row176⟩,⟨177,spec1Row177⟩,⟨178,spec1Row178⟩,⟨179,spec1Row179⟩,⟨180,spec1Row180⟩,⟨181,spec1Row181⟩,⟨182,spec1Row182⟩,⟨183,spec1Row183⟩,⟨184,spec1Row184⟩,⟨185,spec1Row185⟩,⟨186,spec1Row186⟩,⟨187,spec1Row187⟩,⟨188,spec1Row188⟩,⟨189,spec1Row189⟩,⟨190,spec1Row190⟩,⟨191,spec1Row191⟩,⟨192,spec1Row192⟩,⟨193,spec1Row193⟩,⟨194,spec1Row194⟩,⟨195,spec1Row195⟩,⟨196,spec1Row196⟩,⟨197,spec1Row197⟩,⟨198,spec1Row198⟩,⟨199,spec1Row199⟩,⟨200,spec1Row200⟩,⟨201,spec1Row201⟩,⟨202,spec1Row202⟩,⟨203,spec1Row203⟩,⟨204,spec1Row204⟩,⟨205,spec1Row205⟩,⟨206,spec1Row206⟩,⟨207,spec1Row207⟩,⟨208,spec1Row208⟩,⟨209,spec1Row209⟩,⟨210,spec1Row210⟩,⟨211,spec1Row211⟩,⟨212,spec1Row212⟩,⟨213,spec1Row213⟩,⟨214,spec1Row214⟩,⟨215,spec1Row215⟩,⟨216,spec1Row216⟩,⟨217,spec1Row217⟩,⟨218,spec1Row218⟩,⟨219,spec1Row219⟩,⟨220,spec1Row220⟩,⟨221,spec1Row221⟩,⟨222,spec1Row222⟩,⟨223,spec1Row223⟩,⟨224,spec1Row224⟩,⟨225,spec1Row225⟩,⟨226,spec1Row226⟩,⟨227,spec1Row227⟩,⟨228,spec1Row228⟩,⟨229,spec1Row229⟩,⟨230,spec1Row230⟩,⟨231,spec1Row231⟩,⟨232,spec1Row232⟩]
theorem spec1Valid (i : Fin 233) : spectralRow spec1 i = true := by
  have ok : ∀ j : Fin 233, certified[j].val = j := by decide +kernel
  exact ok i ▸ certified[i].property

end Frankl.Clock0905.Data
