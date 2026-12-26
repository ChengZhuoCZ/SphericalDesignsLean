import SphericalDesigns.Dense.Scalar

/-! The exact per-pair lower estimate includes a debit for the first
alias whenever the band covers the corresponding order. -/
namespace SphericalDesigns.Dense
open Real Finset
noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

def Spot.nominal (g : Spot) : Site := ⟨g.q,g.w,0,0,0,0,0⟩

def pay (a : Prices) (l h : ℕ) (v u s t : ℝ) :=
  weighted a.big v+weighted a.small u +
  (weighted a.good s+weighted a.weak t)*(l:ℝ)^2 +
  (weighted a.bad s+weighted a.loss t)*(h:ℝ)^2

def sample (L p d l h : ℕ) (x : Vec) (g : Spot) :=
  pay (price g.q h) l h
      (dot d x (g.north true p)) (dot d x (g.north false p))
      (dot d x (g.east true p)) (dot d x (g.east false p)) +
    weighted (charge L l h g.nominal) (dot d x (g.first p))

def packedSite (d L l h : ℕ) (t : Site) (u i : ℕ) :=
  let a := price t.q h
  V d t a u i + H d t a u i * (l:ℤ)^2 + J d t a u i * (h:ℤ)^2 + F d L l h t u i

variable {g : Spot} {t : Site} {D : Data} {d L l h p : ℕ} (x : Vec)

lemma cost_pair {b : ℕ} {z w a c : ℤ} {y v : Vec} {X e R : ℝ}
    (u : Near d X e (rawCol d b z) y) (f : Near d X e (rawCol d b w) v)
    (k : |a| ≤ 2^30) (m : |c| ≤ 2^30) (r : 2^30*(e*(e+2*X)) ≤ R) :
    |value d x (fun i j => a*outer d b z i j + c*outer d b w i j) -
      (weighted a (dot d x y) + weighted c (dot d x v))| ≤ 2*R*size d x^2 := by
  rw [value_add,add_sub_add_comm]
  exact (add_bound (u.cost x k r) (f.cost x m r)).trans_eq (by ring)

lemma cost_pair_sq {b : ℕ} {z w a c : ℤ} {y v : Vec} {X e R : ℝ}
    (u : Near d X e (rawCol d b z) y) (f : Near d X e (rawCol d b w) v)
    (k : |a| ≤ 2^30) (m : |c| ≤ 2^30) (r : 2^30*(e*(e+2*X)) ≤ R) (j : l ≤ 999) :
    |value d x (fun i j => (a*outer d b z i j + c*outer d b w i j)*(l:ℤ)^2) -
      (weighted a (dot d x y)+weighted c (dot d x v))*(l:ℝ)^2| ≤ 2*R*size d x^2*10^6 := by
  rw [value_mul,Int.cast_pow,Int.cast_natCast,←sub_mul]
  exact mul_bound (cost_pair x u f k m r) (by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact_mod_cast (Nat.pow_le_pow_left j 2).trans (by decide : (999:ℕ)^2 ≤ 10^6))

theorem Test.estimate (v : Test d p g t) (k : Placed D.L g) (u : Small d t) (e : D.L ≤ 999)
    (r : p ≤ 1) (w : d ≤ 512) (m : l ≤ h) (n : h ≤ 999) :
    |value d x (packedSite d D.L l h t)-sample D.L p d l h x g| ≤ 1/20000*size d x^2 := by
  obtain ⟨a,b,c,j,i,z⟩ := priced u.low u.high n
  have v₁ := v.north_near k u r w true
  have v₂ := v.north_near k u r w false
  have t₁ := v.east_near k u r w true
  have t₂ := v.east_near k u r w false
  have y := cost_pair x v₁ v₂ a b (by norm_num : 2^30*(5/10^24*(5/10^24+2*2048):ℝ) ≤ 1/10^10)
  have m₁ := cost_pair_sq x t₁ t₂ c j (by norm_num :
    2^30*(2/10^24*(2/10^24+2*1024):ℝ) ≤ 5/10^12) (m.trans n)
  have m₂ := cost_pair_sq x t₁ t₂ i z (by norm_num :
    2^30*(2/10^24*(2/10^24+2*1024):ℝ) ≤ 5/10^12) n
  have f := (v.fee_near k u r w).fee x (charge_bound (D:=D) u e l h)
  have eq : charge D.L l h g.nominal = charge D.L l h t := by
    simp only [Spot.nominal,charge,v.q,v.w]
  unfold packedSite; simp only [sample,pay,eq,←v.q]
  rw [value_add,value_add,value_add,add_sub_add_comm,add_sub_add_comm,add_sub_add_comm]
  refine (add_bound (add_bound (add_bound y m₁) m₂) f).trans ?_
  linarith only [sq_nonneg (size d x)]

def fromSites (d L l h : ℕ) (ts : List Site) (u i : ℕ) :=
  collectSites d V ts (some h) u i + collectSites d H ts (some h) u i * (l:ℤ)^2 +
    collectSites d J ts (some h) u i * (h:ℤ)^2 + fees d L l h ts u i

lemma fromSites_cons (d L l h : ℕ) (t : Site) (ts : List Site) :
    fromSites d L l h (t::ts) = fun i j => packedSite d L l h t i j + fromSites d L l h ts i j := by
  funext i j
  simp only [fromSites,collectSites,fees,packedSite,prev,List.map_cons,List.sum_cons];ring

lemma all_estimates {gs : List Spot} {ts : List Site} (e : D.L ≤ 999)
    (v : List.Forall₂ (Test d p) gs ts) (k : ∀ g ∈ gs, Placed D.L g)
    (u : ∀ t ∈ ts, Small d t) (r : p ≤ 1) (w : d ≤ 512) (m : l ≤ h) (n : h ≤ 999) :
    |value d x (fromSites d D.L l h ts) - (gs.map (sample D.L p d l h x)).sum| ≤
      gs.length*(1/20000)*size d x^2 := by
  induction v with
  | nil => simp [fromSites,collectSites,fees,value,quad]
  | @cons a b as bs v vs ih =>
    rw [List.forall_mem_cons] at k u
    rw [fromSites_cons,value_add,List.map_cons,List.sum_cons,add_sub_add_comm]
    refine (add_bound (v.estimate (D:=D) x k.1 u.1 e r w m n) (ih k.2 u.2)).trans_eq ?_
    rw [List.length_cons,Nat.cast_add,Nat.cast_one];ring

end
end SphericalDesigns.Dense
