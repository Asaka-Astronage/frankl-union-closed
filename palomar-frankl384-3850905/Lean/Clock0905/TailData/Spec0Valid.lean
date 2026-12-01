module

public import Clock0905.TailData.Spec0Part00
public import Clock0905.TailData.Spec0Part01
public import Clock0905.TailData.Spec0Part02
public import Clock0905.TailData.Spec0Part03
public import Clock0905.TailData.Spec0Part04
public import Clock0905.TailData.Spec0Part05
public import Clock0905.TailData.Spec0Part06
public import Clock0905.TailData.Spec0Part07
public import Clock0905.TailData.Spec0Part08
public import Clock0905.TailData.Spec0Part09
public import Clock0905.TailData.Spec0Part10
public import Clock0905.TailData.Spec0Part11
public import Clock0905.TailData.Spec0Part12
public import Clock0905.TailData.Spec0Part13
public import Clock0905.TailData.Spec0Part14
public import Clock0905.TailData.Spec0Part15
public import Clock0905.TailData.Spec0Part16
public import Clock0905.TailData.Spec0Part17
public import Clock0905.TailData.Spec0Part18
public import Clock0905.TailData.Spec0Part19

@[expose] public section

namespace Clock0905Private.TailData.Spec0Valid
end Clock0905Private.TailData.Spec0Valid
open Clock0905Private.TailData.Spec0Valid

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def _root_.Clock0905Private.TailData.Spec0Valid.certified : Vector (Subtype (fun i : Fin 233 => spectralRow spec0 i = true)) 233 := #v[⟨0,spec0Row0⟩,⟨1,spec0Row1⟩,⟨2,spec0Row2⟩,⟨3,spec0Row3⟩,⟨4,spec0Row4⟩,⟨5,spec0Row5⟩,⟨6,spec0Row6⟩,⟨7,spec0Row7⟩,⟨8,spec0Row8⟩,⟨9,spec0Row9⟩,⟨10,spec0Row10⟩,⟨11,spec0Row11⟩,⟨12,spec0Row12⟩,⟨13,spec0Row13⟩,⟨14,spec0Row14⟩,⟨15,spec0Row15⟩,⟨16,spec0Row16⟩,⟨17,spec0Row17⟩,⟨18,spec0Row18⟩,⟨19,spec0Row19⟩,⟨20,spec0Row20⟩,⟨21,spec0Row21⟩,⟨22,spec0Row22⟩,⟨23,spec0Row23⟩,⟨24,spec0Row24⟩,⟨25,spec0Row25⟩,⟨26,spec0Row26⟩,⟨27,spec0Row27⟩,⟨28,spec0Row28⟩,⟨29,spec0Row29⟩,⟨30,spec0Row30⟩,⟨31,spec0Row31⟩,⟨32,spec0Row32⟩,⟨33,spec0Row33⟩,⟨34,spec0Row34⟩,⟨35,spec0Row35⟩,⟨36,spec0Row36⟩,⟨37,spec0Row37⟩,⟨38,spec0Row38⟩,⟨39,spec0Row39⟩,⟨40,spec0Row40⟩,⟨41,spec0Row41⟩,⟨42,spec0Row42⟩,⟨43,spec0Row43⟩,⟨44,spec0Row44⟩,⟨45,spec0Row45⟩,⟨46,spec0Row46⟩,⟨47,spec0Row47⟩,⟨48,spec0Row48⟩,⟨49,spec0Row49⟩,⟨50,spec0Row50⟩,⟨51,spec0Row51⟩,⟨52,spec0Row52⟩,⟨53,spec0Row53⟩,⟨54,spec0Row54⟩,⟨55,spec0Row55⟩,⟨56,spec0Row56⟩,⟨57,spec0Row57⟩,⟨58,spec0Row58⟩,⟨59,spec0Row59⟩,⟨60,spec0Row60⟩,⟨61,spec0Row61⟩,⟨62,spec0Row62⟩,⟨63,spec0Row63⟩,⟨64,spec0Row64⟩,⟨65,spec0Row65⟩,⟨66,spec0Row66⟩,⟨67,spec0Row67⟩,⟨68,spec0Row68⟩,⟨69,spec0Row69⟩,⟨70,spec0Row70⟩,⟨71,spec0Row71⟩,⟨72,spec0Row72⟩,⟨73,spec0Row73⟩,⟨74,spec0Row74⟩,⟨75,spec0Row75⟩,⟨76,spec0Row76⟩,⟨77,spec0Row77⟩,⟨78,spec0Row78⟩,⟨79,spec0Row79⟩,⟨80,spec0Row80⟩,⟨81,spec0Row81⟩,⟨82,spec0Row82⟩,⟨83,spec0Row83⟩,⟨84,spec0Row84⟩,⟨85,spec0Row85⟩,⟨86,spec0Row86⟩,⟨87,spec0Row87⟩,⟨88,spec0Row88⟩,⟨89,spec0Row89⟩,⟨90,spec0Row90⟩,⟨91,spec0Row91⟩,⟨92,spec0Row92⟩,⟨93,spec0Row93⟩,⟨94,spec0Row94⟩,⟨95,spec0Row95⟩,⟨96,spec0Row96⟩,⟨97,spec0Row97⟩,⟨98,spec0Row98⟩,⟨99,spec0Row99⟩,⟨100,spec0Row100⟩,⟨101,spec0Row101⟩,⟨102,spec0Row102⟩,⟨103,spec0Row103⟩,⟨104,spec0Row104⟩,⟨105,spec0Row105⟩,⟨106,spec0Row106⟩,⟨107,spec0Row107⟩,⟨108,spec0Row108⟩,⟨109,spec0Row109⟩,⟨110,spec0Row110⟩,⟨111,spec0Row111⟩,⟨112,spec0Row112⟩,⟨113,spec0Row113⟩,⟨114,spec0Row114⟩,⟨115,spec0Row115⟩,⟨116,spec0Row116⟩,⟨117,spec0Row117⟩,⟨118,spec0Row118⟩,⟨119,spec0Row119⟩,⟨120,spec0Row120⟩,⟨121,spec0Row121⟩,⟨122,spec0Row122⟩,⟨123,spec0Row123⟩,⟨124,spec0Row124⟩,⟨125,spec0Row125⟩,⟨126,spec0Row126⟩,⟨127,spec0Row127⟩,⟨128,spec0Row128⟩,⟨129,spec0Row129⟩,⟨130,spec0Row130⟩,⟨131,spec0Row131⟩,⟨132,spec0Row132⟩,⟨133,spec0Row133⟩,⟨134,spec0Row134⟩,⟨135,spec0Row135⟩,⟨136,spec0Row136⟩,⟨137,spec0Row137⟩,⟨138,spec0Row138⟩,⟨139,spec0Row139⟩,⟨140,spec0Row140⟩,⟨141,spec0Row141⟩,⟨142,spec0Row142⟩,⟨143,spec0Row143⟩,⟨144,spec0Row144⟩,⟨145,spec0Row145⟩,⟨146,spec0Row146⟩,⟨147,spec0Row147⟩,⟨148,spec0Row148⟩,⟨149,spec0Row149⟩,⟨150,spec0Row150⟩,⟨151,spec0Row151⟩,⟨152,spec0Row152⟩,⟨153,spec0Row153⟩,⟨154,spec0Row154⟩,⟨155,spec0Row155⟩,⟨156,spec0Row156⟩,⟨157,spec0Row157⟩,⟨158,spec0Row158⟩,⟨159,spec0Row159⟩,⟨160,spec0Row160⟩,⟨161,spec0Row161⟩,⟨162,spec0Row162⟩,⟨163,spec0Row163⟩,⟨164,spec0Row164⟩,⟨165,spec0Row165⟩,⟨166,spec0Row166⟩,⟨167,spec0Row167⟩,⟨168,spec0Row168⟩,⟨169,spec0Row169⟩,⟨170,spec0Row170⟩,⟨171,spec0Row171⟩,⟨172,spec0Row172⟩,⟨173,spec0Row173⟩,⟨174,spec0Row174⟩,⟨175,spec0Row175⟩,⟨176,spec0Row176⟩,⟨177,spec0Row177⟩,⟨178,spec0Row178⟩,⟨179,spec0Row179⟩,⟨180,spec0Row180⟩,⟨181,spec0Row181⟩,⟨182,spec0Row182⟩,⟨183,spec0Row183⟩,⟨184,spec0Row184⟩,⟨185,spec0Row185⟩,⟨186,spec0Row186⟩,⟨187,spec0Row187⟩,⟨188,spec0Row188⟩,⟨189,spec0Row189⟩,⟨190,spec0Row190⟩,⟨191,spec0Row191⟩,⟨192,spec0Row192⟩,⟨193,spec0Row193⟩,⟨194,spec0Row194⟩,⟨195,spec0Row195⟩,⟨196,spec0Row196⟩,⟨197,spec0Row197⟩,⟨198,spec0Row198⟩,⟨199,spec0Row199⟩,⟨200,spec0Row200⟩,⟨201,spec0Row201⟩,⟨202,spec0Row202⟩,⟨203,spec0Row203⟩,⟨204,spec0Row204⟩,⟨205,spec0Row205⟩,⟨206,spec0Row206⟩,⟨207,spec0Row207⟩,⟨208,spec0Row208⟩,⟨209,spec0Row209⟩,⟨210,spec0Row210⟩,⟨211,spec0Row211⟩,⟨212,spec0Row212⟩,⟨213,spec0Row213⟩,⟨214,spec0Row214⟩,⟨215,spec0Row215⟩,⟨216,spec0Row216⟩,⟨217,spec0Row217⟩,⟨218,spec0Row218⟩,⟨219,spec0Row219⟩,⟨220,spec0Row220⟩,⟨221,spec0Row221⟩,⟨222,spec0Row222⟩,⟨223,spec0Row223⟩,⟨224,spec0Row224⟩,⟨225,spec0Row225⟩,⟨226,spec0Row226⟩,⟨227,spec0Row227⟩,⟨228,spec0Row228⟩,⟨229,spec0Row229⟩,⟨230,spec0Row230⟩,⟨231,spec0Row231⟩,⟨232,spec0Row232⟩]
theorem spec0Valid (i : Fin 233) : spectralRow spec0 i = true := by
  have ok : ∀ j : Fin 233, certified[j].val = j := by decide +kernel
  exact ok i ▸ certified[i].property

end Frankl.Clock0905.Data
