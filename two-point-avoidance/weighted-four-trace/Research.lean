import Std

/- A job states exactly what is meant, including its domain and dependencies.
   There is no constructor "close because nothing was found". -/
namespace Research
structure Job (α : Type) where
  eligible : α → Prop
  claim : α → Prop

variable {α : Type} (J : Job α)
def Goal := ∀ x, J.eligible x → J.claim x
structure Refutation where
  point : α
  valid : J.eligible point
  fails : ¬ J.claim point

-- A local theorem can be used only after its prerequisites have been supplied.
structure Fragment where
  region : α → Prop
  proof : ∀ x, J.eligible x → region x → J.claim x

structure Conditional (assumption : Prop) where
  region : α → Prop
  proof : assumption → ∀ x, J.eligible x → region x → J.claim x

def discharge {A : Prop} (c : Conditional J A) (h : A) : Fragment J :=
  ⟨c.region, c.proof h⟩

abbrev Book := List (Fragment J)
variable {J}
def Covered (B : Book J) (x : α) : Prop := ∃ e ∈ B, e.region x
def Pending (B : Book J) (x : α) : Prop := J.eligible x ∧ ¬ Covered B x
def Next (B : Book J) : Job α := ⟨Pending B, J.claim⟩

theorem covered_sound {B : Book J} {x : α}
    (hx : J.eligible x) (h : Covered B x) : J.claim x := by
  obtain ⟨e,_,he⟩ := h
  exact e.proof x hx he

theorem finish (B : Book J) (complete : ∀ x, J.eligible x → Covered B x) :
    Goal J := fun x hx => covered_sound hx (complete x hx)

theorem residual (B : Book J) : Goal J ↔ Goal (Next B) := by
  constructor
  · exact fun h x hx => h x hx.1
  · intro h x hx
    by_cases c : Covered B x
    · exact covered_sound hx c
    · exact h x ⟨hx,c⟩

theorem no_conflict (win : Goal J) (r : Refutation J) : False :=
  r.fails (win r.point r.valid)

theorem preserve (B : Book J) (r : Refutation J) : Pending B r.point :=
  ⟨r.valid, fun hc => r.fails (covered_sound r.valid hc)⟩

def liftCounter (B : Book J) (r : Refutation (Next B)) : Refutation J :=
  ⟨r.point,r.valid.1,r.fails⟩

theorem merge (B C : Book J) (x : α) :
    Pending (B ++ C) x ↔ Pending B x ∧ Pending C x := by
  simp only [Pending,Covered,List.mem_append]
  grind

theorem reorder (B C : Book J) (x : α) :
    Pending (B ++ C) x ↔ Pending (C ++ B) x := by
  rw [merge, merge, and_comm]

theorem duplicate (B : Book J) (x : α) : Pending (B ++ B) x ↔ Pending B x := by
  rw [merge, and_self]

theorem grow (B C : Book J) (x : α) : Pending (B ++ C) x → Pending B x :=
  fun h => ((merge B C x).mp h).1

-- Only domains and conclusions connected by this explicit bridge can share evidence.
def transport {K : Job α} (e : Fragment J)
    (sub : ∀ x, K.eligible x → e.region x → J.eligible x)
    (imp : ∀ x, K.eligible x → e.region x → J.claim x → K.claim x) : Fragment K :=
  ⟨e.region,fun x hx hr => imp x hx hr (e.proof x (sub x hx hr) hr)⟩

-- A hand-designed replacement task must match the remainder, or cover it conservatively.
def subjob (J : Job α) (P : α → Prop) : Job α := ⟨fun x => J.eligible x ∧ P x, J.claim⟩
theorem sufficesOn (B : Book J) (P : α → Prop)
    (contains : ∀ x, Pending B x → P x)
    (answer : Goal (subjob J P)) : Goal J :=
  (residual B).mpr fun x h => answer x ⟨h.1,contains x h⟩

-- Split on a predicate without sacrificing or duplicating cases.
theorem split (B : Book J) (p : α → Prop) :
    Goal J ↔ Goal (subjob (Next B) p) ∧ Goal (subjob (Next B) (fun x => ¬ p x)) := by
  rw [residual B]
  constructor
  · exact fun h => ⟨fun x hx => h x hx.1, fun x hx => h x hx.1⟩
  · intro h x hx
    by_cases t : p x
    · exact h.1 x ⟨hx,t⟩
    · exact h.2 x ⟨hx,t⟩

-- Evidence for discovery and for impossibility of the same search.
structure Search (α : Type) where
  domain : α → Prop
  works : α → Prop
def Search.exclusion (S : Search α) : Job α := ⟨S.domain,fun x => ¬ S.works x⟩
theorem Search.closed (S : Search α) :
    Goal S.exclusion ↔ ¬ ∃ x, S.domain x ∧ S.works x := by
  simp [Goal, Search.exclusion]
def Search.found (S : Search α) (x : α) (hx : S.domain x) (w : S.works x) :
    Refutation S.exclusion := ⟨x,hx,fun h => h w⟩

-- For a finite index, expose an executable, proof-carrying queue. No assumption
-- of exhaustiveness is made for the candidate universe itself.
structure Plan (B : Book J) (ι : Type) where
  bucket : α → ι
  active : ι → Bool
  safe : ∀ x, Pending B x → active (bucket x) = true

def Plan.task {B : Book J} {ι : Type} (P : Plan B ι) (i : ι) :=
  subjob (Next B) (fun x => P.bucket x = i)

theorem Plan.exact {B : Book J} {ι : Type} (P : Plan B ι) :
    Goal J ↔ ∀ i, P.active i = true → Goal (P.task i) := by
  constructor
  · exact fun h _ _ x hx => h x hx.1.1
  · exact fun h => (residual B).mpr fun x hx => h (P.bucket x) (P.safe x hx) x ⟨hx,rfl⟩
theorem Plan.unique {B : Book J} {ι : Type} (P : Plan B ι) (i j : ι) (x : α)
    (hi : (P.task i).eligible x) (hj : (P.task j).eligible x) : i = j :=
  hi.2.symm.trans hj.2

-- The list actually delivered must contain every active key. A missing key
-- cannot be hidden by a scheduler.
def Plan.queue {B : Book J} {ι : Type} (P : Plan B ι) (keys : List ι) :=
  keys.filter P.active
theorem Plan.dispatch {B : Book J} {ι : Type} (P : Plan B ι) (keys : List ι)
    (all : ∀ i, i ∈ keys) :
    Goal J ↔ ∀ i ∈ P.queue keys, Goal (P.task i) := by
  rw [P.exact]
  simp [Plan.queue, all]

-- No result carries no information, including when a run is paused.
inductive Reply (J : Job α) where
  | solved (proof : Goal J)
  | refuted (w : Refutation J)
  | partialProof (e : Fragment J)
  | pending
def record (B : Book J) : Reply J → Book J
  | .partialProof f => f :: B
  | .solved h => ⟨fun _ => True, fun x hx _ => h x hx⟩ :: B
  | .refuted _ | .pending => B
theorem pause (B : Book J) : record B .pending = B := rfl
theorem after_solved (B : Book J) (h : Goal J) (x : α) :
    ¬ Pending (record B (.solved h)) x := by
  intro hx
  exact hx.2 ⟨_,List.mem_cons_self, trivial⟩
theorem after_reply (B : Book J) (r : Reply J) (x : α) :
    Pending (record B r) x → Pending B x := by
  cases r <;> simp [record, Pending, Covered] <;> grind
end Research
