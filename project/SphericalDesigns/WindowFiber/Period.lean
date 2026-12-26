import SphericalDesigns.WindowFiber.Physical
import SphericalDesigns.WindowFiber.Continuous
namespace SphericalDesigns.Wind
open Finset Real Complex ZMod
noncomputable section
set_option maxHeartbeats 1200000
def mesh (L M:ℕ):ℝ:=Tperiod L/M
def Gsignal{L:ℕ}(A:Frequencies L→ℂ)(r:ℝ)(i:Bool)(y:ℝ):ℂ:=
 modeFun (fun v=>how i false (valK v) r*A v) y
lemma base_sample{L M:ℕ}[NeZero M](l:0<L)(k:Frequencies L)(j:ZMod M):
 stdAddChar ((signedK k:ZMod M)*j)=Xchar (valK k) ((j.val:ℝ)*mesh L M):=by
 have q:(L:ℂ)≠0:=by exact_mod_cast l.ne'
 have u:=ZMod.stdAddChar_coe (N:=M) (signedK k*(j.val:ℤ))
 rw[Int.cast_mul,Int.cast_natCast,ZMod.natCast_zmod_val] at u
 rw[u];unfold Xchar valK mesh Tperiod;congr 1;push_cast;field_simp <;>ring
def site{M:ℕ}(L:ℕ)(z s:Shift M)(b:Bool)(j:ZMod M):ℝ:=
 (j.val:ℝ)*mesh L M + (if b then -(1/2) else 1/2) + displ z s b j
lemma true_wing{L M:ℕ}[NeZero M](l:0<L)(A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(i b:Bool)(j:ZMod M):
 moved (Bcoef A r i b) (displ z s b) j=Gsignal A r i (site L z s b j):=by
 change (∑v,Complex.exp _*(_*stdAddChar ((signedK v:ZMod M)*j)))=_
 apply sum_congr rfl;intro v _
 rw[base_sample l];unfold Bcoef phaseHalf Xchar site
 rw[show ((j.val:ℝ)*mesh L M+(if b then -(1/2) else 1/2)+displ z s b j:ℝ)=displ z s b j+((if b then -(1/2) else 1/2)+(j.val:ℝ)*mesh L M) by ring]
 push_cast
 simp_rw[mul_add,Complex.exp_add]
 have shift:((valK v:ℂ)*I)*((if b then -(1/2) else 1/2:ℝ):ℂ)=((if b then -valK v/2 else valK v/2:ℝ):ℂ)*I:=by cases b <;>push_cast <;>simp <;>ring
 rw[show ((displ z s b j:ℂ)*(I*(valK v:ℂ)))=(valK v:ℂ)*I*(displ z s b j:ℂ) by ring,shift];ring
lemma actual_pair{L M:ℕ}[NeZero M](l:0<L)(A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(p:Bool×Bool×ZMod M):
 JY A r z s p=mix p.2.1 (Gsignal A r p.1 (site L z s false p.2.2)) (Gsignal A r p.1 (site L z s true p.2.2)):=by
 change mix p.2.1 (moved _ _ p.2.2) (moved _ _ p.2.2)=_
 rw[true_wing l,true_wing l]
lemma integral_gradient {L:ℕ}(l:0<L)(A:Frequencies L→ℂ)(r:ℝ):
 (∫y in (0:ℝ)..Tperiod L,‖Gsignal A r false y‖^2+‖Gsignal A r true y‖^2)=
 Tperiod L*∑v,spectralWeight r (valK v)*‖A v‖^2:=by
 have ct(i:Bool):Continuous (fun y=>‖Gsignal A r i y‖^2):=by unfold Gsignal modeFun;fun_prop
 rw[intervalIntegral.integral_add ((ct false).intervalIntegrable ..) ((ct true).intervalIntegrable ..)]
 simp only[Gsignal,exact_L2 l,←mul_add,←sum_add_distrib]
 congr 1;apply sum_congr rfl;intro v _
 simp only[how,Bool.false_eq_true,if_false,if_true,mul_one,norm_mul,Complex.norm_I,one_mul,Complex.norm_real,Real.norm_eq_abs,mul_pow,sq_abs,spectralWeight];ring
#print axioms integral_gradient
#print axioms actual_pair
end
end SphericalDesigns.Wind
