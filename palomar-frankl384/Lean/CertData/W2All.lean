module

public import CertData.W200
public import CertData.W201
public import CertData.W202
public import CertData.W203
public import CertData.W204
public import CertData.W205
public import CertData.W206
public import CertData.W207
public import CertData.W208
public import CertData.W209
public import CertData.W210
public import CertData.W211
public import CertData.W212
public import CertData.W213
public import CertData.W214
public import CertData.W215

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem w2All : (List.range 141).all (wTest 2) = true := by
  rw [show List.range 141 = w200Ids ++ w201Ids ++ w202Ids ++ w203Ids ++ w204Ids ++ w205Ids ++ w206Ids ++ w207Ids ++ w208Ids ++ w209Ids ++ w210Ids ++ w211Ids ++ w212Ids ++ w213Ids ++ w214Ids ++ w215Ids by decide +kernel]
  simp only [List.all_append,w200Pass,w201Pass,w202Pass,w203Pass,w204Pass,w205Pass,w206Pass,w207Pass,w208Pass,w209Pass,w210Pass,w211Pass,w212Pass,w213Pass,w214Pass,w215Pass, Bool.and_self]

end Frankl.Certificate.Data
