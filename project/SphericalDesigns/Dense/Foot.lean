import SphericalDesigns.Dense.Cuts

/-! The logical form of the input checks. The order condition is
between consecutive pairs, not between the two rings of one pair. -/
namespace SphericalDesigns.Dense
open VerifiedDot Finset
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 8192

structure Foot (L q : ℕ) (a : Beam) : Prop where
  x0 : 0 < a.x
  x1 : a.x < U
  u0 : U ≤ 256*a.u
  u1 : a.u ≤ U
  r0 : 0 < a.inv
  r1 : a.inv ≤ 256*U
  unit : |a.x*a.x+a.u*a.u-U*U| ≤ 2*U
  reciprocal : |a.u*a.inv-U*U| ≤ 256*U
  lower : 4*(L:ℤ)*a.u ≥ (q:ℤ)*U+2^40
  upper : 142*(L:ℤ)*a.u+2^40 ≤ 100*(q:ℤ)*U
  gap : (L:ℤ)*a.x ≥ 2*U

structure Placed (L : ℕ) (g : Spot) : Prop where
  size : g.q = 13 ∨ 15 ≤ g.q
  high : g.q < 2048
  paid : g.q < 110 → 0 < g.w
  fst : Foot L g.q g.a
  snd : g.q ≠ 13 → Foot L g.q g.other
  ord : g.q ≠ 13 → g.other.x ≤ g.a.x

def Gap (L : ℕ) (g h : Spot) := (L:ℤ)*(g.last.x-h.a.x) ≥ h.a.u + 2^40

structure Layout (A : Chart) : Prop where
  low : 127 ≤ A.L
  high : A.L ≤ 999
  mid : 2*A.L ≤ A.mid
  top : A.mid ≤ 4*A.L
  small : 0 < A.r
  big : A.r ≤ 150
  pos : 0 < A.margin
  num : A.spots.length ≤ 271
  total : 2*(A.spots.map Spot.count).sum + A.mid = A.L^2
  has : ∀ g ∈ A.spots, Placed A.L g
  sorted : A.spots.IsChain (Gap A.L)
  funds : fitsRadius A = true

structure Test (d p : ℕ) (g : Spot) (t : Site) : Prop where
  q : t.q = g.q
  w : t.w = g.w
  a : beamOk d p g.a = true
  b : g.q ≠ 13 → beamOk d p g.other = true
  v : Code d 29 (2^28*t.a - derivWord d p (g.a.V p+g.b.V p))
  u : Code d 29 (2^28*t.b - derivWord d p (g.a.V p-g.b.V p))
  h : Code d 139 (2^138*t.s - (g.a.H p+g.b.H p))
  k : Code d 139 (2^138*t.t - (g.a.H p-g.b.H p))
  f : g.q < 110 → Code d 29 (2^28*t.f - (g.a.F p-g.b.F p))
  z : 110 ≤ g.q → t.f = 0

structure Match (A : Chart) (p : ℕ) (D : Data) : Prop where
  lens : D.L = A.L
  parity : D.p = p
  mid : D.mid = A.mid
  margin : D.margin = A.margin
  center : midOk (dim D) D.bank.middle = true
  spots : List.Forall₂ (Test (dim D) p) A.spots D.bank.groups

variable {A : Chart} {D : Data} {d L q p : ℕ} {g : Spot} {a : Beam} {t : Site}

lemma of_place (h : place L q a = true) : Foot L q a := by
  rw [place,decide_eq_true_eq] at h
  obtain ⟨x,y,u,v,r,s,j,k,m,n,i,w,z⟩ := h
  exact ⟨x,y,u,v,r,s,abs_le.mpr ⟨j,k⟩,abs_le.mpr ⟨m,n⟩,i,w,z⟩

lemma of_check (h : checkSpot L g = true) : Placed L g := by
  simp only [checkSpot,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨⟨s,t,j⟩,k⟩,w⟩ := h
  have a (u : g.q ≠ 13) := by
    rw [if_neg u,Bool.and_eq_true,decide_eq_true_eq] at w
    exact w
  exact ⟨s,t,j,of_place k,fun u => of_place (a u).1,fun u => (a u).2⟩

lemma of_ordered {gs : List Spot} (h : ordered L gs = true) :
    (∀ g ∈ gs, Placed L g) ∧ gs.IsChain (Gap L) := by
  induction gs with
  | nil => simp
  | cons g gs ih =>
    cases gs with
    | nil =>
      change (checkSpot L g && true && true) = true at h
      simp at h
      simpa using of_check h
    | cons a gs =>
      change (checkSpot L g && decide (L*(g.last.x-a.a.x) ≥ a.a.u + 2^40) &&
        ordered L (a::gs)) = true at h
      rw [Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq] at h
      obtain ⟨x,y⟩ := ih h.2
      exact ⟨List.forall_mem_cons.mpr ⟨of_check h.1.1,x⟩,List.isChain_cons_cons.mpr ⟨h.1.2,y⟩⟩

lemma layout (h : chartOk A = true) : Layout A := by
  simp only [chartOk,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨⟨a,b,c,e,f,k,m,x,y⟩,l⟩,z⟩ := h
  exact ⟨a,b,c,e,f,k,m,x,y,(of_ordered l).1,(of_ordered l).2,z⟩

lemma of_samples (u : samplesOk d p g t = true) : Test d p g t := by
  simp only [samplesOk,Bool.and_eq_true,decide_eq_true_eq] at u
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨x,y⟩,a⟩,b⟩,v⟩,s⟩,h⟩,k⟩,f⟩ := u
  exact ⟨x,y,a,fun m => by rwa [if_neg m] at b,v,s,h,k,
    fun m => by rwa [if_pos m] at f,fun m => by rwa [if_neg (not_lt.mpr m),beq_iff_eq] at f⟩

lemma of_agree {gs : List Spot} {ts : List Site} (h : agree d p gs ts = true) :
    List.Forall₂ (Test d p) gs ts := by
  induction gs generalizing ts with
  | nil => cases ts <;> first | exact .nil | contradiction
  | cons g gs ih =>
    cases ts with
    | nil => contradiction
    | cons t ts =>
      change (samplesOk d p g t && agree d p gs ts) = true at h
      rw [Bool.and_eq_true] at h
      exact .cons (of_samples h.1) (ih h.2)

lemma of_matches (h : matchesChart A p D = true) : Match A p D := by
  simp only [matchesChart,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨⟨x,y,z,t⟩,m⟩,s⟩ := h
  exact ⟨x,y,z,t,m,of_agree s⟩

end
end SphericalDesigns.Dense
