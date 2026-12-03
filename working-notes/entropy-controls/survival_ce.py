# Survival-shape model (rate q when alive, 0 when dead, P(alive)=s/q, s=1-p).
# If rates along the UNION history also stay in {0,q} (alive u alive = alive), the pointwise
# identity  log N = sum_i E[ CE(r_i ; Q_i^union) ]  charges per high coordinate
#   out(q) = (s/q)^2 * ( -q^2 log q - (1-q^2) log(1-q) )   vs input  in(q) = (s/q) h(q).
# (This is the same phenomenon as the conditional-entropy 'band' theorem; numbers only.)
import math
h=lambda x:-x*math.log(x)-(1-x)*math.log(1-x)
s=1-0.385116
print("q   in    h-output   CE-output   CE/in   KL part")
for q in (s,0.63,0.65,0.67,0.688422):
    a=s/q
    inp=a*h(q); ho=a*a*h(q*q); ce=a*a*(-q*q*math.log(q)-(1-q*q)*math.log(1-q))
    print("%.4f %.4f %.4f %.4f %.4f %.4f"%(q,inp,ho,ce,ce/inp,ce-ho))
