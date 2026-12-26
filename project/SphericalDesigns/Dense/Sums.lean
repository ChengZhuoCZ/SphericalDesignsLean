import SphericalDesigns.Dense.Outer

/-! Each change list represents the difference of two absolute states.
Only the nonpersistent row (the correction allowance) starts afresh. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

def prev (q : ℕ) : Option ℕ → Prices
  | none => blank
  | some r => price q r

def V (d : ℕ) (g : Site) (a : Prices) (u i : ℕ) : ℤ :=
  a.big * outer d 94 g.a u i + a.small * outer d 94 g.b u i
def H (d : ℕ) (g : Site) (a : Prices) (u i : ℕ) : ℤ :=
  a.good * outer d 94 g.s u i + a.weak * outer d 94 g.t u i
def J (d : ℕ) (g : Site) (a : Prices) (u i : ℕ) : ℤ :=
  a.bad * outer d 94 g.s u i + a.loss * outer d 94 g.t u i

def charge (L lo hi : ℕ) (g : Site) : ℤ :=
  if lo ≤ g.q ∧ g.q ≤ hi ∧ (g.q-lo)%2=0 ∧ g.q < 110 then
    -800*(L:ℤ)^2*(g.q:ℤ)^2*(g.w:ℤ) else 0

def F (d L lo hi : ℕ) (g : Site) (u i : ℕ) := charge L lo hi g * outer d 84 g.f u i

def collectSites (d : ℕ) (T : ℕ → Site → Prices → Square) (s : List Site)
    (o : Option ℕ) (u i : ℕ) :=
  (s.map fun g => T d g (prev g.q o) u i).sum

def fees (d L lo hi : ℕ) (s : List Site) (u i : ℕ) :=
  (s.map fun g => F d L lo hi g u i).sum

def net (d : ℕ) (T : ℕ → Site → Prices → Square) (s : List Site)
    (o : Option ℕ) (hi u i : ℕ) :=
  collectSites d T s (some hi) u i - collectSites d T s o u i

variable {d u L lo hi : ℕ} {g : Site}

lemma insert_fee (s : Small d g) (m : u < d) (o : Option ℕ) (r : Update) :
    row (up d L lo hi o g r).fee u = zword 256 d (F d L lo hi g u) + row r.fee u := by
  unfold F charge; simp only [up]
  split
  · rw [row_pair _ _ s.f (by decide) m,packed_outer _ s.f (by decide)]
  · simp [zword]

lemma insert_site (s : Small d g) (m : u < d) (o : Option ℕ) (r : Update) :
    let v := up d L lo hi o g r
    let z := fun (T : ℕ → Site → Prices → Square) =>
      zword 256 d (fun i => T d g (price g.q hi) u i - T d g (prev g.q o) u i)
    row v.main u = z V + row r.main u ∧
    row v.east u = z H + row r.east u ∧
    row v.loss u = z J + row r.loss u := by
  have p (a b : ℤ) (x y : Prices) (w t : Prices → ℤ)
      (ha : Code d 94 a) (hb : Code d 94 b) (xs : List Duo) :
      row (deduct d a (w x-w y) (deduct d b (t x-t y) xs)) u =
        zword 256 d (fun i =>
          (w x*outer d 94 a u i+t x*outer d 94 b u i) -
          (w y*outer d 94 a u i+t y*outer d 94 b u i)) + row xs u := by
    rw [row_insert _ _ ha (by decide) m,row_insert _ _ hb (by decide) m,←add_assoc,zadd]
    congr 1;apply zcongr;intro i _;ring
  simp only [up]
  exact ⟨p _ _ _ _ Prices.big Prices.small s.a s.b _,
    p _ _ _ _ Prices.good Prices.weak s.s s.t _,p _ _ _ _ Prices.bad Prices.loss s.s s.t _⟩

lemma sums (ls : List Site) (s : ∀ g ∈ ls, Small d g) (m : u < d) (o : Option ℕ) (r : Update) :
    let v := ls.foldr (up d L lo hi o) r
    row v.main u = zword 256 d (net d V ls o hi u) + row r.main u ∧
    row v.east u = zword 256 d (net d H ls o hi u) + row r.east u ∧
    row v.loss u = zword 256 d (net d J ls o hi u) + row r.loss u ∧
    row v.fee u = zword 256 d (fees d L lo hi ls u) + row r.fee u := by
  induction ls with
  | nil => simp [net,collectSites,fees,zword]
  | cons g gs ih =>
    simp only [List.forall_mem_cons] at s
    obtain ⟨a,b,c,e⟩ := ih s.2
    obtain ⟨j,k,l⟩ := insert_site (L:=L) (lo:=lo) (hi:=hi) s.1 m o
      (gs.foldr (up d L lo hi o) r)
    simp only [List.foldr_cons,j,k,l,insert_fee s.1 m,a,b,c,e,←add_assoc,zadd]
    refine ⟨?_,?_,?_,?_⟩
    all_goals
      apply congrArg (· + _);apply zcongr;intro i _
      simp only [net,collectSites,fees,List.map_cons,List.sum_cons,prev]
      <;> ring

end
end SphericalDesigns.Dense
