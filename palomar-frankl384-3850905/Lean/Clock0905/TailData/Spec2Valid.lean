module

public import Clock0905.TailData.Spec2Part00
public import Clock0905.TailData.Spec2Part01
public import Clock0905.TailData.Spec2Part02
public import Clock0905.TailData.Spec2Part03
public import Clock0905.TailData.Spec2Part04
public import Clock0905.TailData.Spec2Part05
public import Clock0905.TailData.Spec2Part06
public import Clock0905.TailData.Spec2Part07
public import Clock0905.TailData.Spec2Part08
public import Clock0905.TailData.Spec2Part09
public import Clock0905.TailData.Spec2Part10
public import Clock0905.TailData.Spec2Part11
public import Clock0905.TailData.Spec2Part12
public import Clock0905.TailData.Spec2Part13
public import Clock0905.TailData.Spec2Part14
public import Clock0905.TailData.Spec2Part15
public import Clock0905.TailData.Spec2Part16
public import Clock0905.TailData.Spec2Part17
public import Clock0905.TailData.Spec2Part18
public import Clock0905.TailData.Spec2Part19

@[expose] public section

namespace Clock0905Private.TailData.Spec2Valid
end Clock0905Private.TailData.Spec2Valid
open Clock0905Private.TailData.Spec2Valid

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def _root_.Clock0905Private.TailData.Spec2Valid.certified : Vector (Subtype (fun i : Fin 233 => spectralRow spec2 i = true)) 233 := #v[⟨0,spec2Row0⟩,⟨1,spec2Row1⟩,⟨2,spec2Row2⟩,⟨3,spec2Row3⟩,⟨4,spec2Row4⟩,⟨5,spec2Row5⟩,⟨6,spec2Row6⟩,⟨7,spec2Row7⟩,⟨8,spec2Row8⟩,⟨9,spec2Row9⟩,⟨10,spec2Row10⟩,⟨11,spec2Row11⟩,⟨12,spec2Row12⟩,⟨13,spec2Row13⟩,⟨14,spec2Row14⟩,⟨15,spec2Row15⟩,⟨16,spec2Row16⟩,⟨17,spec2Row17⟩,⟨18,spec2Row18⟩,⟨19,spec2Row19⟩,⟨20,spec2Row20⟩,⟨21,spec2Row21⟩,⟨22,spec2Row22⟩,⟨23,spec2Row23⟩,⟨24,spec2Row24⟩,⟨25,spec2Row25⟩,⟨26,spec2Row26⟩,⟨27,spec2Row27⟩,⟨28,spec2Row28⟩,⟨29,spec2Row29⟩,⟨30,spec2Row30⟩,⟨31,spec2Row31⟩,⟨32,spec2Row32⟩,⟨33,spec2Row33⟩,⟨34,spec2Row34⟩,⟨35,spec2Row35⟩,⟨36,spec2Row36⟩,⟨37,spec2Row37⟩,⟨38,spec2Row38⟩,⟨39,spec2Row39⟩,⟨40,spec2Row40⟩,⟨41,spec2Row41⟩,⟨42,spec2Row42⟩,⟨43,spec2Row43⟩,⟨44,spec2Row44⟩,⟨45,spec2Row45⟩,⟨46,spec2Row46⟩,⟨47,spec2Row47⟩,⟨48,spec2Row48⟩,⟨49,spec2Row49⟩,⟨50,spec2Row50⟩,⟨51,spec2Row51⟩,⟨52,spec2Row52⟩,⟨53,spec2Row53⟩,⟨54,spec2Row54⟩,⟨55,spec2Row55⟩,⟨56,spec2Row56⟩,⟨57,spec2Row57⟩,⟨58,spec2Row58⟩,⟨59,spec2Row59⟩,⟨60,spec2Row60⟩,⟨61,spec2Row61⟩,⟨62,spec2Row62⟩,⟨63,spec2Row63⟩,⟨64,spec2Row64⟩,⟨65,spec2Row65⟩,⟨66,spec2Row66⟩,⟨67,spec2Row67⟩,⟨68,spec2Row68⟩,⟨69,spec2Row69⟩,⟨70,spec2Row70⟩,⟨71,spec2Row71⟩,⟨72,spec2Row72⟩,⟨73,spec2Row73⟩,⟨74,spec2Row74⟩,⟨75,spec2Row75⟩,⟨76,spec2Row76⟩,⟨77,spec2Row77⟩,⟨78,spec2Row78⟩,⟨79,spec2Row79⟩,⟨80,spec2Row80⟩,⟨81,spec2Row81⟩,⟨82,spec2Row82⟩,⟨83,spec2Row83⟩,⟨84,spec2Row84⟩,⟨85,spec2Row85⟩,⟨86,spec2Row86⟩,⟨87,spec2Row87⟩,⟨88,spec2Row88⟩,⟨89,spec2Row89⟩,⟨90,spec2Row90⟩,⟨91,spec2Row91⟩,⟨92,spec2Row92⟩,⟨93,spec2Row93⟩,⟨94,spec2Row94⟩,⟨95,spec2Row95⟩,⟨96,spec2Row96⟩,⟨97,spec2Row97⟩,⟨98,spec2Row98⟩,⟨99,spec2Row99⟩,⟨100,spec2Row100⟩,⟨101,spec2Row101⟩,⟨102,spec2Row102⟩,⟨103,spec2Row103⟩,⟨104,spec2Row104⟩,⟨105,spec2Row105⟩,⟨106,spec2Row106⟩,⟨107,spec2Row107⟩,⟨108,spec2Row108⟩,⟨109,spec2Row109⟩,⟨110,spec2Row110⟩,⟨111,spec2Row111⟩,⟨112,spec2Row112⟩,⟨113,spec2Row113⟩,⟨114,spec2Row114⟩,⟨115,spec2Row115⟩,⟨116,spec2Row116⟩,⟨117,spec2Row117⟩,⟨118,spec2Row118⟩,⟨119,spec2Row119⟩,⟨120,spec2Row120⟩,⟨121,spec2Row121⟩,⟨122,spec2Row122⟩,⟨123,spec2Row123⟩,⟨124,spec2Row124⟩,⟨125,spec2Row125⟩,⟨126,spec2Row126⟩,⟨127,spec2Row127⟩,⟨128,spec2Row128⟩,⟨129,spec2Row129⟩,⟨130,spec2Row130⟩,⟨131,spec2Row131⟩,⟨132,spec2Row132⟩,⟨133,spec2Row133⟩,⟨134,spec2Row134⟩,⟨135,spec2Row135⟩,⟨136,spec2Row136⟩,⟨137,spec2Row137⟩,⟨138,spec2Row138⟩,⟨139,spec2Row139⟩,⟨140,spec2Row140⟩,⟨141,spec2Row141⟩,⟨142,spec2Row142⟩,⟨143,spec2Row143⟩,⟨144,spec2Row144⟩,⟨145,spec2Row145⟩,⟨146,spec2Row146⟩,⟨147,spec2Row147⟩,⟨148,spec2Row148⟩,⟨149,spec2Row149⟩,⟨150,spec2Row150⟩,⟨151,spec2Row151⟩,⟨152,spec2Row152⟩,⟨153,spec2Row153⟩,⟨154,spec2Row154⟩,⟨155,spec2Row155⟩,⟨156,spec2Row156⟩,⟨157,spec2Row157⟩,⟨158,spec2Row158⟩,⟨159,spec2Row159⟩,⟨160,spec2Row160⟩,⟨161,spec2Row161⟩,⟨162,spec2Row162⟩,⟨163,spec2Row163⟩,⟨164,spec2Row164⟩,⟨165,spec2Row165⟩,⟨166,spec2Row166⟩,⟨167,spec2Row167⟩,⟨168,spec2Row168⟩,⟨169,spec2Row169⟩,⟨170,spec2Row170⟩,⟨171,spec2Row171⟩,⟨172,spec2Row172⟩,⟨173,spec2Row173⟩,⟨174,spec2Row174⟩,⟨175,spec2Row175⟩,⟨176,spec2Row176⟩,⟨177,spec2Row177⟩,⟨178,spec2Row178⟩,⟨179,spec2Row179⟩,⟨180,spec2Row180⟩,⟨181,spec2Row181⟩,⟨182,spec2Row182⟩,⟨183,spec2Row183⟩,⟨184,spec2Row184⟩,⟨185,spec2Row185⟩,⟨186,spec2Row186⟩,⟨187,spec2Row187⟩,⟨188,spec2Row188⟩,⟨189,spec2Row189⟩,⟨190,spec2Row190⟩,⟨191,spec2Row191⟩,⟨192,spec2Row192⟩,⟨193,spec2Row193⟩,⟨194,spec2Row194⟩,⟨195,spec2Row195⟩,⟨196,spec2Row196⟩,⟨197,spec2Row197⟩,⟨198,spec2Row198⟩,⟨199,spec2Row199⟩,⟨200,spec2Row200⟩,⟨201,spec2Row201⟩,⟨202,spec2Row202⟩,⟨203,spec2Row203⟩,⟨204,spec2Row204⟩,⟨205,spec2Row205⟩,⟨206,spec2Row206⟩,⟨207,spec2Row207⟩,⟨208,spec2Row208⟩,⟨209,spec2Row209⟩,⟨210,spec2Row210⟩,⟨211,spec2Row211⟩,⟨212,spec2Row212⟩,⟨213,spec2Row213⟩,⟨214,spec2Row214⟩,⟨215,spec2Row215⟩,⟨216,spec2Row216⟩,⟨217,spec2Row217⟩,⟨218,spec2Row218⟩,⟨219,spec2Row219⟩,⟨220,spec2Row220⟩,⟨221,spec2Row221⟩,⟨222,spec2Row222⟩,⟨223,spec2Row223⟩,⟨224,spec2Row224⟩,⟨225,spec2Row225⟩,⟨226,spec2Row226⟩,⟨227,spec2Row227⟩,⟨228,spec2Row228⟩,⟨229,spec2Row229⟩,⟨230,spec2Row230⟩,⟨231,spec2Row231⟩,⟨232,spec2Row232⟩]
theorem spec2Valid (i : Fin 233) : spectralRow spec2 i = true := by
  have ok : ∀ j : Fin 233, certified[j].val = j := by decide +kernel
  exact ok i ▸ certified[i].property

end Frankl.Clock0905.Data
