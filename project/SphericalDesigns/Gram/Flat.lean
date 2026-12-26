import SphericalDesigns.Gram.Patch
import SphericalDesigns.Gram.Entry

/-! A flattened list of (signed weight, sampling column) pairs can
replace repeated table lookups. Both the list and every dot product
are compared by exact integer equality. -/
namespace SphericalDesigns.Construction.Gram.Patch
open SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1800000
set_option maxRecDepth 24000

abbrev Pair := ℤ × ℕ
abbrev Batch := List (List Pair)

def coeff (x i : ℕ) : ℤ := ((x >>> (192*i)) % 2^192 : ℕ) - (2:ℤ)^191
def decode (x : ℕ) : Array ℤ := #[coeff x 0,coeff x 1,coeff x 2,coeff x 3,coeff x 4,coeff x 5,coeff x 6,coeff x 7,coeff x 8,coeff x 9,coeff x 10,coeff x 11,coeff x 12,coeff x 13,coeff x 14,coeff x 15,coeff x 16,coeff x 17,coeff x 18,coeff x 19,coeff x 20,coeff x 21,coeff x 22,coeff x 23,coeff x 24,coeff x 25,coeff x 26,coeff x 27,coeff x 28,coeff x 29,coeff x 30,coeff x 31,coeff x 32,coeff x 33]

def loadLevel (W : Weights) (V : Bank) (d : ℕ) (e : Bool) (n : ℕ) : List Pair :=
  Nat.rec [] (fun p a => (W d e p,V d e p)::a) n

def loadBatch (P : Patch) (V : Bank) (e : Bool) (n : ℕ) : Batch :=
  Nat.rec [] (fun d a => if P.key d = 0 then a else loadLevel P.w V d e 17 :: a) n

def term (i n : ℕ) (a : Pair) : ℤ :=
  let t := Nat.shiftRight a.2 (384*i)
  let u := (Nat.mod t (2^181):ℤ) - 2^180
  if a.1 = 0 then 0 else if u = 0 then 0 else a.1*u*collect 768 n 180 0 t

def total (i n : ℕ) (l : List Pair) := l.foldr (fun a b => term i n a+b) 0
def fold (i n : ℕ) (l : Batch) := l.foldr (fun a b => total i n a+b) 0

lemma term_eq (W : Weights) (V : Bank) (e : Bool) (i n d p : ℕ) :
    term i n (W d e p,V d e p) = contribution W V d e i n p := by
  have s (X : ℕ) : (Nat.mod (Nat.shiftRight X (384*i)) (2^181):ℤ)-2^180 = stored X i := by
    change (↑((X >>> (384*i)) % 2^181 : ℕ) : ℤ) - 2^180 = _
    rw [stored,signedLane,lane,digit,Nat.mod_mod_of_dvd _ (pow_dvd_pow _ (by decide : 180+1 ≤ 384)),
      Nat.shiftRight_eq_div_pow,pow_mul]
  dsimp only [term,contribution]
  rw [s]
  rfl

lemma level_fold (W : Weights) (V : Bank) (e : Bool) (i n d t : ℕ) :
    total i n (loadLevel W V d e t) = accum (contribution W V d e i n) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change term i n (W d e t,V d e t) + total i n (loadLevel W V d e t) = _
    rw [ih,term_eq,add_comm,accum]

lemma batch_fold (P : Patch) (V : Bank) (e : Bool) (i n t : ℕ) :
    fold i n (loadBatch P V e t) = accum (P.act V e i n) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change fold i n (if P.key t = 0 then loadBatch P V e t else
      loadLevel P.w V t e 17 :: loadBatch P V e t) = _
    rw [accum,act]
    split
    · rw [ih,add_zero]
    · change total i n (loadLevel P.w V t e 17) + fold i n (loadBatch P V e t) = _
      rw [ih,level_fold,add_comm];rfl

def Prepared (P : Patch) (V : Bank) (T : Bool → Batch) :=
  ∀ e, T e = loadBatch P V e 304

def Tested (P : Patch) (T : Bool → Batch) (A : Sheet) (l n : ℕ) :=
  ∀ j : Fin n, ∀ e : Bool, A e (l+j.val) = fold (l+j.val) (P.overlap (l+j.val)) (T e)

instance (P : Patch) (T : Bool → Batch) (A : Sheet) (l n : ℕ) :
    Decidable (P.Tested T A l n) := by unfold Tested;infer_instance

variable {V : Bank} {P : Patch} {T : Bool → Batch} {A : Sheet} {i n l : ℕ}

lemma tested (h : P.Prepared V T) (c : P.Tested T A l n) : P.ready V A l n := by
  intro j e
  rw [c j e,h e,batch_fold];rfl

lemma one (h : P.Prepared V T)
    (a : A false i = fold i (P.overlap i) (T false))
    (b : A true i = fold i (P.overlap i) (T true)) : P.ready V A i 1 := by
  apply tested h
  intro j e
  rw [show j.val = 0 by omega,add_zero]
  cases e
  · exact a
  · exact b

def pages (s : ℕ) (G : ℕ → Sheet) : Sheet := fun e i => G (i/s) e i

theorem from_pages {s u : ℕ} {G : ℕ → Sheet} (hs : 0 < s) (hu : P.top ≤ s*u)
    (ok : ∀ k : Fin u, P.ready V (G k.val) (s*k.val) (min s (P.top - s*k.val))) :
    P.ready V (pages s G) 0 P.top := by
  intro j e
  have k : j.val/s < u := (Nat.div_lt_iff_lt_mul hs).mpr
    (by rw [mul_comm];exact lt_of_lt_of_le j.isLt hu)
  have a := Nat.div_add_mod j.val s
  have b := Nat.mod_lt j.val hs
  have c := ok ⟨j.val/s,k⟩ ⟨j.val%s,by dsimp;omega⟩ e
  dsimp only at c
  rw [a] at c
  rwa [zero_add,pages]

end SphericalDesigns.Construction.Gram.Patch
