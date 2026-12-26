import SphericalDesigns.Box954.ActualSite
import SphericalDesigns.Direct954.SourceAlgebra
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Kernel.Characteristic.Direct954
noncomputable section
set_option maxHeartbeats 1200000
def indexAt(s:Bool)(i:ℕ):Fin 504:=⟨if s then 503-min i 503 else min i 503,by split <;>omega⟩
lemma indexAt_eq(s:Bool){i:ℕ}(h:i<504):
 (indexAt s i).val=if s then 503-i else i:=by
 unfold indexAt;dsimp only;rw[Nat.min_eq_left (by omega)]
lemma distinct_window(s:Bool){n:ℕ}(h:n≤504):Function.Injective (fun i:Fin n=>indexAt s i.val):=by
 intro x y eq;have t:=congrArg Fin.val eq
 rw[indexAt_eq s (show x.val<504 by omega),indexAt_eq s (show y.val<504 by omega)] at t
 apply Fin.ext;cases s <;>simp at t <;>omega
/-- Restrict the budget of the ORIGINAL ordered 504-site vector to either end.
In particular it cannot be spent independently on the two ends, the 15 orders,
or the two parities. -/
lemma window_mass(s:Bool)(f:Fin 504→ℝ)(pos:∀i,0≤f i){n:ℕ}(h:n≤504):
 realTotal (List.range n) (fun i=>f (indexAt s i))≤∑i,f i:=by
 unfold realTotal;rw[finite_sum]
 let g:Fin n→Fin 504:=fun i=>indexAt s i.val
 have inj:Function.Injective g:=distinct_window s h
 calc
  _=∑i∈(univ.image g),f i:= (Finset.sum_image (f:=f) (fun _ _ _ _ eq=>inj eq)).symm
  _≤_:=Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun i _ _=>pos i)
namespace AtSite
variable (P:(j:Fin 504)→AtSite j)
def yr(s:Bool)(i k:ℕ):ℝ:=(srcs:ℝ)*(P (indexAt s i)).base (k+1)
def hr(s:Bool)(i k:ℕ):ℝ:=(srcs:ℝ)*(P (indexAt s i)).moved (k+1)
def ew(s:Bool)(i:ℕ):ℝ:=(P (indexAt s i)).allowance
theorem one_site_energy(b:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(j:Fin 504):
 (P j).E≤(85/1000:ℝ)^2:=
 (single_le_sum (f:=fun h:Fin 504=>(P h).E) (fun i _=>(P i).Epos) (mem_univ j)).trans b
theorem one_total_budget(b:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)(s:Bool){n:ℕ}(h:n≤504):
 realTotal (List.range n) (ew P s)≤1:=by
 have sum:=window_mass s (fun j=>(P j).allowance) (fun j=>(P j).allowance_pos) h
 apply sum.trans
 simp only[allowance,←sum_div];exact (div_le_one (by norm_num : (0:ℝ)<(85/1000)^2)).2 b
def valAt(c d:ℕ)(μ:ℤ)(zz:Array Nat)(F:ℕ→ℕ→ℝ):ℝ:=
 realTotal (List.range (d+126)) (fun j=>realTotal (List.range 15) (fun n=>(termQ c d μ zz j n:ℝ)*F j n))
theorem near_actual(c d:ℕ)(μ:ℤ)(zz:Array Nat)(s:Bool)(hd:d<58)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 let v:=closeLow c d μ zz s
 (v.lo:ℝ)-v.mot≤valAt c d μ zz (yr P s)+valAt c d μ zz (hr P s) ∧
 valAt c d μ zz (yr P s)+valAt c d μ zz (hr P s)≤(v.hi:ℝ)+v.mot:=by
 have data(j:ℕ)(hj:j∈List.range (d+126)):localV s j=cells[(indexAt s j).val]!:=by
   unfold localV;rw[indexAt_eq s (by have u:=List.mem_range.mp hj;omega)]
 have H:=actual_scan c d μ zz s (yr P s) (hr P s) (ew P s)
   (fun j _=>(P (indexAt s j)).allowance_pos)
   (fun j hj k hk=>by rw[data j hj];exact ((P _).actual_low_base ⟨k,List.mem_range.mp hk⟩).1)
   (fun j hj k hk=>by rw[data j hj];exact ((P _).actual_low_base ⟨k,List.mem_range.mp hk⟩).2)
   (fun j hj k hk=>by rw[data j hj];exact (P _).actual_low_motion ⟨k,List.mem_range.mp hk⟩ (one_site_energy P total _))
 exact with_budget _ H (one_total_budget P total s (by omega)) (close_nonnegative ..)
end AtSite
#print axioms AtSite.near_actual
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
