import SphericalDesigns.WindowFiber.Grid
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
namespace SphericalDesigns.Wind
open Finset Complex MeasureTheory
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1200000
def Xchar(u y:ℝ):ℂ:=Complex.exp ((u:ℂ)*I*(y:ℂ))
@[fun_prop] lemma Xcont(u:ℝ):Continuous (Xchar u):=by unfold Xchar;fun_prop
lemma Xdiff(u v y:ℝ):Xchar u y*conj (Xchar v y)=Xchar (u-v) y:=by
 unfold Xchar;rw[←Complex.exp_conj,←Complex.exp_add];congr 1
 simp only[map_mul,Complex.conj_I,Complex.conj_ofReal,Complex.ofReal_sub];ring
def Tperiod(L:ℕ):ℝ:=2*Real.pi*L
lemma int_modes{L:ℕ}(l:0<L)(i j:Frequencies L):
 (∫y in (0:ℝ)..Tperiod L,Xchar (valK i-valK j) y)=if i=j then (Tperiod L:ℂ) else 0:=by
 by_cases e:i=j
 · subst j;simp[Xchar]
 rw[if_neg e]
 have ne:signedK i-signedK j≠0:=by intro z;apply e;apply Fin.ext;unfold signedK at z;omega
 have q:(L:ℂ)≠0:=by exact_mod_cast l.ne'
 have nz:((valK i-valK j:ℝ):ℂ)*I≠0:=by
   apply mul_ne_zero _ Complex.I_ne_zero
   have h:((signedK i-signedK j:ℤ):ℂ)≠0:=by exact_mod_cast ne
   simp only[valK,Complex.ofReal_sub,Complex.ofReal_div,Complex.ofReal_intCast,Complex.ofReal_natCast,←sub_div]
   apply div_ne_zero _ q;simpa using h
 unfold Xchar
 rw[integral_exp_mul_complex nz]
 have u:((valK i-valK j:ℝ):ℂ)*I*(Tperiod L:ℂ)=(↑(signedK i-signedK j):ℂ)*(2*(Real.pi:ℂ)*I):=by
   unfold valK Tperiod;push_cast;field_simp <;>ring
 rw[u,Complex.exp_int_mul_two_pi_mul_I];simp
def modeFun{L:ℕ}(A:Frequencies L→ℂ)(y:ℝ):ℂ:=∑i,A i*Xchar (valK i) y
theorem exact_L2 {L:ℕ}(l:0<L)(A:Frequencies L→ℂ):
 (∫y in (0:ℝ)..Tperiod L,‖modeFun A y‖^2)=Tperiod L*∑i,‖A i‖^2:=by
 let g(i j:Frequencies L)(y:ℝ):ℂ:=(A i*conj (A j))*Xchar (valK i-valK j) y
 have ct(i j:Frequencies L):Continuous (g i j):=by dsimp[g];fun_prop
 have expd(y:ℝ):(((‖modeFun A y‖^2:ℝ):ℂ))=∑i,∑j,g i j y:=by
   rw[Complex.sq_norm,←Complex.mul_conj];simp only[modeFun,map_sum,map_mul,Finset.sum_mul,Finset.mul_sum]
   rw[Finset.sum_comm]
   apply sum_congr rfl;intro i _
   apply sum_congr rfl;intro j _
   unfold g;rw[←Xdiff];ring
 apply Complex.ofReal_injective
 rw[←intervalIntegral.integral_ofReal]
 simp_rw[expd]
 rw[intervalIntegral.integral_finset_sum (fun i _=>(continuous_finset_sum _ (fun j _=>ct i j)).intervalIntegrable ..),Complex.ofReal_mul,Complex.ofReal_sum,mul_sum]
 apply sum_congr rfl;intro i _
 rw[intervalIntegral.integral_finset_sum (fun j _=>(ct i j).intervalIntegrable ..)]
 dsimp only[g]
 simp_rw[intervalIntegral.integral_const_mul,int_modes l]
 rw[Finset.sum_eq_single i (fun j _ h=>by simp[h.symm]) (by simp)]
 simp[Complex.sq_norm,Complex.mul_conj,mul_comm]
#print axioms exact_L2
end
end SphericalDesigns.Wind
