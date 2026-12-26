import SphericalDesigns.PolarPhysicalGridBridge
import SphericalDesigns.PolarSmoothClip
namespace SphericalDesigns.Construction.PolarSinc
open Real Complex Latitude Latitude.Kernel BoxFFT
open Latitude.Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 1500000
def H954:ℝ:=π/(2*α954)
def tPair(s:Bool):ℂ→ℂ:=pairG s 954 H954 α954
lemma ar_eq:((C954.αr:ℚ):ℝ)=α954:=by norm_num[C954.αr,α954]
lemma tpair_grid(s:Bool)(j:ℤ):tPair s ((j:ℂ)/1024)=C954.unblended s ((j:ℝ)/1024):=by
 let x:ℝ:=(j:ℝ)/1024
 have m:=actual_grid_eq (j-1024)
 rw[show ((j-1024:ℤ):ℂ)/1024=(x:ℂ)-1 by dsimp[x];push_cast;ring,
    show ((j-1024:ℤ):ℝ)/1024=x-1 by dsimp[x];push_cast;ring] at m
 have p:smoothG 954 H954 α954 (x:ℂ)=gRaw 954 α954 x:=by
   simpa only[x,H954,Complex.ofReal_div,Complex.ofReal_intCast,Complex.ofReal_ofNat] using actual_grid_eq j
 change smoothG 954 H954 α954 ((x:ℂ)-1)=gRaw 954 α954 (x-1) at m
 have f:C954.phys (α954*x)=gRaw 954 α954 x:=by
   unfold C954.phys;rw[ar_eq];change gRaw 954 α954 (α954*x/α954)=_;rw[mul_div_cancel_left₀ _ alpha954params.1.ne']
 have e:C954.phys (α954*x-α954)=gRaw 954 α954 (x-1):=by
   unfold C954.phys;rw[ar_eq];change gRaw 954 α954 ((α954*x-α954)/α954)=_;congr 1;field_simp[alpha954params.1.ne'] <;>ring
 unfold tPair C954.unblended
 rw[ar_eq,show (j:ℂ)/1024=(x:ℂ) by dsimp[x];push_cast;rfl]
 change pairG s 954 H954 α954 (x:ℂ)=component s (pairAt α954 x C954.phys)
 unfold pairG pairAt twoInverse
 rw[p,m,f,e]
 rw[show 1/2*(α954*x-(α954*x-α954))=α954/2 by ring,
    show 1/2*(α954*x-α954)=α954*(x-1)/2 by ring,
    show 1/2*(α954*x)=α954*x/2 by ring]
 cases s <;>unfold merPart component <;>simp only[Bool.false_eq_true,ite_false,ite_true]
 all_goals push_cast <;>ring
lemma clip_on{t:ℝ}(tl: -(1/20)≤t)(tu:t≤21/20):clipped t=t:=(clip_local tl tu).self_of_nhds
theorem actual_blend (s:Bool)(j:ℕ)(hj:j<1024):
 Operator.blendF (clippedTrace (tPair s)) (centered j)=Operator.blendF (C954.unblended s) (centered j):=by
 let x:ℝ:=(centered j:ℚ)
 let r:=C954.idx j
 have e:x=(r:ℝ)/1024:=C954.index_eq j
 have t0:=tpair_grid s r
 change tPair s ((r:ℂ)/1024)=C954.unblended s ((r:ℝ)/1024) at t0
 have core:tPair s (x:ℂ)=C954.unblended s x:=by rw[e];push_cast;exact t0
 have nxt:tPair s ((x+1:ℝ):ℂ)=C954.unblended s (x+1):=by
   have h:=tpair_grid s (r+1024); rw[show ((r+1024:ℤ):ℝ)/1024=x+1 by rw[e];push_cast;ring,
    show ((r+1024:ℤ):ℂ)/1024=((x+1:ℝ):ℂ) by rw[e];push_cast;ring] at h;exact h
 have b:=cent_rng hj;change -(1/2:ℝ)≤x ∧ x≤1/2 at b
 change Operator.blendF _ x=Operator.blendF _ x
 unfold Operator.blendF clippedTrace
 by_cases lo:x≤ -(1/20)
 · rw[blend_low lo];simp only[Complex.ofReal_zero,zero_mul,zero_add,sub_zero,Complex.ofReal_one,one_mul]
   rw[clip_on (by linarith[b.1]) (by linarith)];exact nxt
 by_cases hi:1/20≤x
 · rw[blend_high hi];simp only[Complex.ofReal_one,one_mul,sub_self,Complex.ofReal_zero,zero_mul,add_zero]
   rw[clip_on (by linarith) (by linarith[b.2])];exact core
 rw[clip_on (by linarith) (by linarith[b.2]),clip_on (by linarith[b.1]) (by linarith),core,nxt]
#print axioms actual_blend
end
end SphericalDesigns.Construction.PolarSinc
