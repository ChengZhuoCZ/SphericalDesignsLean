import SphericalDesigns.Box954.ChartReadout
import SphericalDesigns.Box954.MotionAction
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex Real Kernel.Characteristic.Direct954 Joint954
noncomputable section
set_option maxHeartbeats 1100000
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
def windowPacket(s:Bool)(c:Bool)(d:ℤ)(m:ℕ):ℂ:=
 ((packet c d (fun (i:Fin m) (n:Fin 15)=>yr P s i.val n.val+hr P s i.val n.val):ℝ):ℂ)/(dex*srcs:ℂ)
lemma data_at_offset(c:Bool)(n:Fin 15)(i:Fin 250):
 kfun (classIx c) n.val (offs i)=cf c n.val i.val:=by
 rw[same_k,extterm,if_pos (by unfold offs;omega)]
 congr 1;unfold offs;omega
/-- Northern physical convolution in outward coordinates. No truncation of
local inputs is left over: the finite section cannot reach a more distant site. -/
theorem north_readout(c:Bool)(d:ℤ){m:ℕ}(window:d+125<(m:ℤ))(north:m≤252):
 packetNL P c d=windowPacket P false c d m:=by
 unfold packetNL windowPacket packet
 push_cast;congr 1
 rw[sum_comm (f:=fun (i:Fin m) (k:Fin 15) => (extterm c k (d-(i.val:ℤ)):ℂ) *
    (((yr P false i.val k.val:ℝ):ℂ)+((hr P false i.val k.val:ℝ):ℂ)))]
 apply sum_congr rfl;intro n _
 have h:=to_site_order c n d (fun j:Fin m=>uword P false n j.val)
 simp only [uword,Complex.ofReal_add] at h
 rw[←h]
 apply sum_congr rfl;intro i _
 rw[data_at_offset];congr 1
 have v:=chart_window P false n (m:=m) (j:=d-offs i) (by unfold offs;omega) north
 simpa only[Bool.false_eq_true,↓reduceIte,sideOrder,one_mul,uword,Complex.ofReal_add,offs] using v
#print axioms north_readout
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
