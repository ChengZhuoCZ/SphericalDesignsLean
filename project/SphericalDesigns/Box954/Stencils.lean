import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.SourceSolve954.AdjointFinite
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Kernel.Characteristic.Direct954 SourceSolve Joint954 Finset
noncomputable section
set_option maxHeartbeats 1400000
/-- Unsigned distribution for a single OUTWARD end; the signs of both the
stored kernel entries and the actual common angular input are retained. -/
def packet(c:Bool)(d:ℤ){m:ℕ}(F:Fin m→Fin 15→ℝ):ℝ:=
 ∑j,∑k,(extterm c k (d-(j.val:ℤ)):ℝ)*F j k
/-- Integer-semantic version of the joint row; the correction 2^20, kernel
10^12 and dual 10^12 are left explicit, hence independent of float arithmetic. -/
theorem finite_stencil {m:ℕ}(c:Bool)(d:ℕ)(μ:ℤ)(a:AWitness)(zz:Array Nat)(F:Fin m→Fin 15→ℝ)
 (H:∀j:Fin m,∀k:Fin 15,termQ (classIx c) d μ zz j.val k.val=
   (2^20*extterm c k ((d:ℤ)-(j.val:ℤ))-μ*extterm false k (-(j.val:ℤ)))*10^12+
   2^20*∑i∈range 250,a.w i*extterm (sel i) k (-1-(i%125:ℕ)-(j.val:ℤ))):
 (∑j:Fin m,∑k:Fin 15,(termQ (classIx c) d μ zz j.val k.val:ℝ)*F j k)=
 (2^20*packet c d F-(μ:ℝ)*packet false 0 F)*10^12+
 2^20*∑i∈range 250,(a.w i:ℝ)*packet (sel i) (-1-(i%125:ℕ)) F:=by
 unfold packet
 simp only [zero_sub]
 have cell(j:Fin m)(k:Fin 15): (termQ (classIx c) d μ zz j.val k.val:ℝ)*F j k=
   (2^20*((extterm c k ((d:ℤ)-j.val):ℝ)*F j k)-
   (μ:ℝ)*((extterm false k (-(j.val:ℤ)):ℝ)*F j k))*10^12+
   2^20*∑i∈range 250,(a.w i:ℝ)*((extterm (sel i) k (-1-(i%125:ℕ)-(j.val:ℤ)):ℝ)*F j k):=by
    rw[H];push_cast
    rw[add_mul,mul_assoc (1048576:ℝ),Finset.sum_mul]
    congr 1
    · ring
    · rw[show (2:ℝ)^20=1048576 from by norm_num];congr 1;apply sum_congr rfl;intro i _;ring
 simp only[cell,Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.sum_mul,←Finset.mul_sum]
 congr 1
 congr 1
 calc
  _=∑i∈range 250,∑j:Fin m,∑k:Fin 15,(a.w i:ℝ)*((extterm (sel i) k (-1-(i%125:ℕ)-(j.val:ℤ)):ℝ)*F j k):=by
    simp_rw[show ∀j:Fin m,(∑k:Fin 15,∑i∈range 250,(a.w i:ℝ)*((extterm (sel i) k (-1-(i%125:ℕ)-(j.val:ℤ)):ℝ)*F j k))=
      ∑i∈range 250,∑k:Fin 15,(a.w i:ℝ)*((extterm (sel i) k (-1-(i%125:ℕ)-(j.val:ℤ)):ℝ)*F j k) from fun _=>sum_comm]
    exact sum_comm
  _= _:=by simp_rw[mul_sum]
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
