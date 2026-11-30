module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def prodTree132 (n : ℕ) : ℕ := (if n < 4 then (if n < 2 then (if n < 1 then 1558385140895055 else 1203326168214991) else (if n < 3 then 1021014300633553 else 928401577273291)) else (if n < 6 then (if n < 5 then 881685678912266 else 844101939399589) else (if n < 7 then 835618716233690 else (if n < 8 then 834769839645447 else 834675513777893))))
def prodTree133 (n : ℕ) : ℕ := (if n < 4 then (if n < 2 then (if n < 1 then 834660420315620 else 643260382818399) else (if n < 3 then 545169166229350 else 495395148792481)) else (if n < 6 then (if n < 5 then 455178233554251 else 446076937856310) else (if n < 7 then 445165704753893 else 445064444143345)))
def prodTree134 (n : ℕ) : ℕ := (if n < 3 then (if n < 1 then 445060393504904 else (if n < 2 then 342426862427260 else 289914496163623)) else (if n < 5 then (if n < 4 then 247190314604161 else 237477070296378) else (if n < 6 then 236503558606228 else 236395365686871)))
def prodTree135 (n : ℕ) : ℕ := (if n < 3 then (if n < 1 then 236394283710792 else (if n < 2 then 181611237480016 else 136593593460554)) else (if n < 4 then 126279986346444 else (if n < 5 then 125244327654608 else 125129204649534)))
def prodTree136 (n : ℕ) : ℕ := (if n < 2 then (if n < 1 then 125128916826616 else 78142428413652) else (if n < 3 then 67249957994837 else (if n < 4 then 66152400800490 else 66030350727629)))
def prodTree137 (n : ℕ) : ℕ := (if n < 2 then (if n < 1 then 28244711632444 else 16192218438954) else (if n < 3 then 14953615181275 else 14815510057963))
def prodTree138 (n : ℕ) : ℕ := (if n < 1 then 3284989519829 else (if n < 2 then 1872506379753 else 1711809560094))
def prodTree139 (n : ℕ) : ℕ := (if n < 1 then 374550669294 else 194206807388)
def prodTree140 (n : ℕ) : ℕ := 0

end Frankl.Certificate.Data.Fast
