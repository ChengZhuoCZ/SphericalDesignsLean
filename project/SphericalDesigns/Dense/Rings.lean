import SphericalDesigns.Dense.MainTerm

/-! One unconditional radial estimate per order for a chart whose
integer checks have all passed. -/
namespace SphericalDesigns.Dense
open Finset Real Polar
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

abbrev Layer (A : Chart) := Fin A.spots.length
def Chart.atLayer (A : Chart) (j : Layer A) := A.spots.get j

lemma at_sum {M : Type*} [AddCommMonoid M] (A : Chart) (f : Spot → M) :
    (A.spots.map f).sum = ∑ j, f (A.atLayer j) := by
  rw [←Fin.sum_ofFn]
  congr 1
  exact List.ext_getElem (by simp) (fun _ _ _ => by simp [Chart.atLayer])

variable {A : Chart} {D : Data} {p d k m l h : ℕ} {v : Fin (k+1) → ℝ} {x : Vec}

lemma Layout.place (u : Layout A) (j : Layer A) : Placed A.L (A.atLayer j) :=
  u.has _ (List.get_mem ..)

lemma eq_mid (a : p ≤ 1) : waveF p (π/2) = equator := by
  funext i
  have c : cos (i*π) = (-1:ℝ)^i := by simpa using cos_nat_mul_pi_sub 0 i
  rcases (show p=0 ∨ p=1 by omega) with rfl|rfl
  · simp only [waveF,freq,if_true,equator,Nat.cast_zero,
      show (2*(i:ℝ)+0)*(π/2) = i*π by ring,c]
  · simp only [waveF,freq,if_neg (by decide : ¬1=0),equator,Nat.cast_one,
      show (2*(i:ℝ)+1)*(π/2) = i*π+π/2 by ring,sin_add_pi_div_two,c]

lemma Native.mid (y : Native d p m k v x) (r : p ≤ 1) (w : l ≤ m) :
    100*A.mid*(dot d x equator)^2 * (l:ℝ)^2 ≤ 100*A.mid*(Eval m k v (π/2))^2 := by
  rw [←y.south,sin_pi_div_two,div_one,eq_mid r,mul_pow,mul_comm ((m:ℝ)^2),←mul_assoc]
  exact mul_le_mul_of_nonneg_left (by exact_mod_cast Nat.pow_le_pow_left w 2) (by positivity)

def Radial (A : Chart) (m k : ℕ) (v : Fin (k+1) → ℝ) :=
  A.margin*(∑ i, v i^2) + 100*(A.L:ℝ)^2*(∑ j : Layer A,
    (A.atLayer j).w*((A.atLayer j).primary m k v)^2) ≤
  100*((∑ j : Layer A, ((A.atLayer j).award m k v true+
      (A.atLayer j).award m k v false)) + A.mid*(Eval m k v (π/2))^2)

lemma radial (w : Layout A) (s : Shape D) (e : Match A p D)
    (pol : polynomialOk (dim D) p D.bank.poly = true)
    (t : m+k < A.L) (r : m%2=p) (a : evenBand k v) (u : m=0 → v 0=0)
    (b : Covered D m True) : Radial A m k v := by
  obtain ⟨l,h,bs,lo,hi,z,o,_,strict,bd⟩ := b
  have y' := a.native (D:=D) (by rw [e.lens];exact t) (r.trans e.parity.symm)
  rw [e.parity] at y'
  obtain ⟨x,y⟩ := y'
  have k' := y.bound w s e (by rw [e.lens];omega) (r.trans e.parity.symm) u pol lo hi z
    (strict trivial) bd
  rw [collected,at_sum] at k'
  have j := sum_le_sum (s:=univ) fun i _ => y.sample (w.place i) lo hi
    (o.trans (e.parity.trans r.symm))
  simp only [sum_sub_distrib,mul_assoc,←mul_sum] at j
  have f := y.mid (A:=A) (e.parity ▸ s.bit) lo
  unfold Radial
  linarith only [k',j,f]

theorem Ready.radial {E O : Data} {ps : List Plan} (u : Ready A E O ps)
    (t : m+k < A.L) (a : evenBand k v) (z : m=0 → v 0=0) : Radial A m k v := by
  rcases Nat.mod_two_eq_zero_or_one m with r|r
  · have e := of_matches u.eSamples
    have s := data_shape u.even
    exact Dense.radial (layout u.geo) s e u.eBasis t r a z
      (u.e.covered s (by rw [e.lens];omega) (r.trans e.parity.symm) (fun _ => u.first))
  · have e := of_matches u.oSamples
    have s := data_shape u.odd
    obtain ⟨qs,p⟩ := u.o
    exact Dense.radial (layout u.geo) s e u.oBasis t r a z
      (p.covered s (by rw [e.lens];omega) (r.trans e.parity.symm)
        (fun h => (by have := e.parity;omega)))

end
end SphericalDesigns.Dense
