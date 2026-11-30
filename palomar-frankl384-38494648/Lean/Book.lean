module

public import TailLedger

@[expose] public section

namespace Frankl.Compact
open Reduction GridRounding Finset
noncomputable section
abbrev Book := List Cut

def Book.col (book : Book) (b : High) := Vec.listSum (book.map (fun c => c.column b))
def Book.active (book : Book) (b : High) := (book.map (fun c => c.active b)).sum
def Book.price (book : Book) := (book.map Cut.price).sum
def Book.loss (book : Book) := (book.map Cut.loss).sum

variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}
variable (D : Scene p A)

theorem book_sound (src : Source p A) (book : Book) :
    (∑ b, pay D b (book.col b)) ≤ (∑ b,(book.active b:ℝ)*D.prof 10 b.castSucc) +
      (book.price:ℝ)*middleCredit D + (book.loss:ℝ)*D.highMassValue := by
  induction book with
  | nil => simp [Book.col,Book.active,Book.price,Book.loss,Vec.listSum,pay_zero]
  | cons c cs ih =>
    have h := cut_sound D src c
    have col (b : High) : Book.col (c::cs) b=(c.column b).add (Book.col cs b) := rfl
    have act (b : High) : Book.active (c::cs) b=c.active b+Book.active cs b := by simp [Book.active]
    have price : Book.price (c::cs)=c.price+Book.price cs := by simp [Book.price]
    have loss : Book.loss (c::cs)=c.loss+Book.loss cs := by simp [Book.loss]
    simp only [col,act,price,loss,pay_add,Nat.cast_add,add_mul,sum_add_distrib]
    linarith only [h,ih]
end
end Frankl.Compact
