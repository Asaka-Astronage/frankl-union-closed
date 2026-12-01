module

public import Clock0905.Primal
public import Clock0905.Cash
public import Clock0905.ActualSpectral

@[expose] public section

namespace Clock0905Private.LowFloor
end Clock0905Private.LowFloor
open Clock0905Private.LowFloor

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data
noncomputable section
theorem _root_.Clock0905Private.LowFloor.zeroCost {n : ℕ} (T : Finset (Coords n)) (xs : List (Coords n)) :
    cost (fun _ _ => (0:ℝ)) T xs=0 := by induction xs generalizing T <;> simp_all [cost]

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
theorem low_input_ge : 0 ≤ lowInput F G := by
  unfold lowInput; rw [← zeroCost (finish G.high G.middle) G.low]
  exact cost_mono (reads_mono G.lowPath (fun T i _ _ _ _ => History.input_nonneg (FamilyLaw.p F) (FamilyLaw.member F) T i))
theorem low_v_ge : 0 ≤ lowTotal F G := by
  unfold lowTotal; rw [← zeroCost (finish G.high G.middle) G.low]
  apply cost_mono; apply reads_mono G.lowPath; intros; exact le_max_left ..
theorem low_u_cap : lowU F G ≤ 2*lowInput F G := by
  unfold lowU lowInput; rw [← cost_scale]
  exact cost_mono (reads_mono G.lowPath (fun T i _ _ _ _ => independent_cap (FamilyLaw.p F) (FamilyLaw.member F) T i))

def budgetPrice : ℕ := ((List.ofFn (fun i : Fin 77 => (Cut.inside i).price)).sum +
  (List.ofFn (fun i : Fin 2 => (Cut.boundary i).price)).sum)
def adaptivePrice : ℕ := (List.ofFn (fun i : Fin 72 => chargeRows[i].price)).sum
theorem budget_price : budgetPrice = 10260782439 := by decide +kernel
theorem adaptive_price : adaptivePrice = 425478465 := by decide +kernel
theorem finite_price : budgetPrice = 4309016964+5951765475 := by rw [budget_price]

def scalar (E U V : ℝ) :=
  90002082342*(U-E) +
    9997917658*((coefSpectral:ℝ)*(2*(1229819/2000000)*E-U)-E) +
    8530124712*((coefOne:ℝ)*(2*(1229819/2000000)*E-U)-V) +
    (budgetPrice:ℝ)*(V-E)-(adaptivePrice:ℝ)*E

theorem scalar_floor (E U V : ℝ) (he : 0 ≤ E) (hu : U ≤ 2*E) (hv : 0 ≤ V) :
    9998*E ≤ scalar E U V := by
  unfold scalar
  rw [budget_price,adaptive_price]
  norm_num [coefOne,coefSpectral]
  linarith only [he,hu,hv]
theorem low_floor : 9998*lowInput F G ≤ scalar (lowInput F G) (lowU F G) (lowTotal F G) :=
  scalar_floor _ _ _ (low_input_ge F G) (low_u_cap F G) (low_v_ge F G)
end
end Frankl.Clock0905
