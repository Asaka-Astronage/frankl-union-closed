import ThirdRank.Bounds

namespace NagelRank.ThirdTable
/-- On each rectangle use the upper tangent for each input and the four
lower corner values for the separately concave output. -/
def cornerTest (c : Certificate) (l r u v x y : ℚ) : Bool := decide (
  (c.slope*x + max c.intercept (-c.slope*l))*tangent ((u+v)/2) y +
  (c.slope*y + max c.intercept (-c.slope*u))*tangent ((l+r)/2) x ≤ 2*(ent (x*y)).1)

def rect (c : Certificate) (l r u v : ℚ) : Bool :=
  cornerTest c l r u v l u && cornerTest c l r u v l v &&
  cornerTest c l r u v r u && cornerTest c l r u v r v

def grid (c : Certificate) (l r u v : ℚ) : ℕ → Bool
  | 0 => false
  | n+1 =>
    r ≤ 1/256 || v ≤ 1/256 || (999999/1000000 ≤ l && 999999/1000000 ≤ u) ||
    rect c l r u v ||
    (let m := (l+r)/2; let p := (u+v)/2
     grid c l m u p n && grid c l m p v n && grid c m r u p n && grid c m r p v n)

end NagelRank.ThirdTable
