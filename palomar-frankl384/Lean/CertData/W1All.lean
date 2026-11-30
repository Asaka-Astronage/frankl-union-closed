module

public import CertData.W100
public import CertData.W101
public import CertData.W102
public import CertData.W103
public import CertData.W104
public import CertData.W105
public import CertData.W106
public import CertData.W107
public import CertData.W108
public import CertData.W109
public import CertData.W110
public import CertData.W111
public import CertData.W112
public import CertData.W113
public import CertData.W114
public import CertData.W115

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem w1All : (List.range 141).all (wTest 1) = true := by
  rw [show List.range 141 = w100Ids ++ w101Ids ++ w102Ids ++ w103Ids ++ w104Ids ++ w105Ids ++ w106Ids ++ w107Ids ++ w108Ids ++ w109Ids ++ w110Ids ++ w111Ids ++ w112Ids ++ w113Ids ++ w114Ids ++ w115Ids by decide +kernel]
  simp only [List.all_append,w100Pass,w101Pass,w102Pass,w103Pass,w104Pass,w105Pass,w106Pass,w107Pass,w108Pass,w109Pass,w110Pass,w111Pass,w112Pass,w113Pass,w114Pass,w115Pass, Bool.and_self]

end Frankl.Certificate.Data
