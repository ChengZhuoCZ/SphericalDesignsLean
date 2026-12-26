import SphericalDesigns.Box954.ChartReadout
import SphericalDesigns.Box954.BoundaryFlip
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex Real Kernel.Characteristic.Direct954 Joint954
noncomputable section
set_option maxHeartbeats 1000000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
def chartQ(s:Bool)(n:Fin 15)(m:ℕ)(j:ℤ):ℂ:=
 extendWindow (fun i:Fin m=>uword P s n i.val) j/(srcs:ℂ)
lemma chartQ_eq(s:Bool)(n:Fin 15)(m:ℕ)(j:ℤ)(jh:j<m)(mh:m≤252):
 extWorld P n (if s then 503-j else j)/(srcs:ℂ)=sideOrder s n*chartQ P s n m j:=by
 rw[chart_window P s n jh mh];unfold chartQ;ring
lemma side_norm(s:Bool)(n:Fin 15):‖sideOrder s n‖=1:=by cases s <;>simp[sideOrder,norm_pow]
lemma chartQ_cap(s:Bool)(n:Fin 15)(m:ℕ)(j:ℤ)(jh:j<m)(mh:m≤252)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖chartQ P s n m j‖≤(normCap n:ℝ):=by
 have z:=chartQ_eq P s n m j jh mh
 have q:=congrArg norm z
 rw[norm_mul,side_norm,one_mul,norm_div] at q
 rw[←q];have w:‖extWorld P n (if s then 503-j else j)‖≤(caps[n.val]!:ℝ):=(world_caps P total n _).1
 unfold normCap;push_cast;rw[show ‖(srcs:ℂ)‖=(10:ℝ)^8 by norm_num[srcs]];exact div_le_div_of_nonneg_right w (by norm_num)
def orient(c:Bool):ℂ:=if c then -1 else 1
lemma signedFactor(c:Bool)(n:Fin 15):
 orient c*sideOrder true n=(phase c n.val:ℂ):=by
 unfold orient phase sideOrder;cases c <;>push_cast <;>simp
def frontQ(s c:Bool)(d:ℤ)(m:ℕ)(n:Fin 15):ℂ:=
 ∑i∈range 250,closedQ c n i*chartQ P s n m (d+125-(i:ℤ))
def rearQ(c:Bool)(d:ℤ)(m:ℕ)(n:Fin 15):ℂ:=
 ∑i∈range 250,closedQ c n i*chartQ P true n m (d+(i:ℤ)-125)
lemma south_order(c:Bool)(d:ℤ){m:ℕ}(w:d+125<m)(h:m≤252)(n:Fin 15)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 ‖frontQ P true c d m n-orient c*(sideOrder true n*rearQ P c d m n)‖≤(reflectCharge n:ℝ):=by
 let v:ℕ→ℂ:=fun i=>chartQ P true n m (d+125-(i:ℤ))
 have a:=reflected_window c n v (chartQ_cap P true n m _ (by omega) h total) (chartQ_cap P true n m _ (by omega) h total)
 have eq:(∑i∈range 250,closedQ c n i*v (250-i))=rearQ P c d m n:=by
  unfold rearQ;apply sum_congr rfl;intro i hi
  have inside:=mem_range.mp hi;dsimp[v];congr 2;omega
 rw[←mul_assoc,signedFactor,←eq];exact a
#print axioms south_order
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
