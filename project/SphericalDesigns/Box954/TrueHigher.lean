import SphericalDesigns.Mass954.ActualRows
import SphericalDesigns.LatitudeConvolutionRemainder
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Transition.Geom
noncomputable section
set_option maxHeartbeats 800000
/-- Unequal cardinalities are allowed for a collapsed (one-ring) site.
A genuine split site has two equal populations at the two latitudes. -/
theorem unequal_pair {p q:ℕ}{z s:ℝ}(valid:p=q ∨ s=0)(b:ℕ):
 ((p:ℝ)*(z+s)^b+(q:ℝ)*(z-s)^b)/(b.factorial:ℝ)=
 ((p:ℝ)+q)*rawMoment b z s:=by
 unfold rawMoment
 rcases valid with h|h
 · subst q;ring
 · subst s;simp only[add_zero,sub_zero];ring
/-- The pair can have different finite index *types* and different cardinalities.
The square budget is for their union, not twice the global budget. -/
theorem two_motion {I J:Type*}[Fintype I][Fintype J](b:ℕ)(bp:1≤b)
 (z w:ℝ)(f:I→ℝ)(g:J→ℝ){E H:ℝ}
 (zp:|z|≤1)(wp:|w|≤1)(fl:∀i,|z+f i|≤1)(gl:∀i,|w+g i|≤1)
 (e:∑i,(f i)^2≤E)(h:∑i,(g i)^2≤H)(fe:|∑i,f i|≤13/100*E)
 (ge:|∑i,g i|≤13/100*H)(budget:E+H≤(16/100:ℝ)^2):
 |motionNumer b z f+motionNumer b w g|≤(16/100:ℝ)^2*((b:ℝ)^2*(106/100:ℝ)^b):=by
 obtain ⟨n,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega:b≠0)
 have a:=ring_motion n f zp fl e fe
 have b0:=ring_motion n g wp gl h ge
 have c:= (abs_add_le (motionNumer (n+1) z f) (motionNumer (n+1) w g)).trans (add_le_add a b0)
 rw[←mul_add] at c
 have pos:0≤((n+1:ℝ)*13/100+(n:ℝ)*(n+1)/2):=by positivity
 have x:0≤(n+1:ℝ)*(13/100)+(n:ℝ)*(n+1)/2:=by positivity
 apply c.trans ((mul_le_mul_of_nonneg_left budget x).trans ?_)
 have ge1:1≤(106/100:ℝ)^(n+1):=one_le_pow₀ (by norm_num)
 have ge2:=mul_le_mul_of_nonneg_left ge1 (sq_nonneg (n+1:ℝ))
 rw [mul_comm ((_:ℝ)+_)]
 apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
 calc
  _ ≤ (n+1:ℝ)^2:=by nlinarith only[Nat.cast_nonneg (α:=ℝ) n,sq_nonneg (n:ℝ)]
  _ ≤ _:=by simpa only[mul_one,Nat.cast_succ] using ge2

def signedRemainder(b:ℕ)(z v s m:ℝ){I J:Type*}[Fintype I][Fintype J]
 (f:I→ℝ)(g:J→ℝ):ℝ:=
 m*(rawMoment b z s-originLinear b z v)+
 (motionNumer b (z+s) f+motionNumer b (z-s) g)/(b.factorial:ℝ)
/-- The radial source used on the RHS is exactly the fully moved moment minus
the actual origin linearization, including the nonlinear portion at the one-ring pole. -/
theorem moved_sum_eq (b:ℕ){p q:ℕ}{z v s:ℝ}(same:p=q ∨ s=0)
 (f:Fin p→ℝ)(g:Fin q→ℝ):
 ((∑i,(z+s+f i)^b)+(∑i,(z-s+g i)^b))/(b.factorial:ℝ)-
 ((p:ℝ)+q)*originLinear b z v=signedRemainder b z v s ((p:ℝ)+q) f g:=by
 have a:=unequal_pair same b (z:=z)
 unfold signedRemainder motionNumer
 simp only[sum_sub_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
 rw[mul_sub,←a];ring
/-- Every actual high order in the 504 physical cells obeys the hypothesis of
the absolutely converging Fourier tail; this is not an input oracle for high-order sources. -/
theorem full_power_bound (j:Fin 504)(b:ℕ)(hb:16≤b){X Y s:ℝ}
 (box:(atRing (Tables.grid sourceIndex) (distIx j)).represented X Y)
 (shape:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2)
 {I J:Type*}[Fintype I][Fintype J](f:I→ℝ)(g:J→ℝ){E H:ℝ}
 (zp:|X/mass j.val+s|≤1)(wp:|X/mass j.val-s|≤1)
 (fl:∀i,|X/mass j.val+s+f i|≤1)(gl:∀i,|X/mass j.val-s+g i|≤1)
 (e:∑i,(f i)^2≤E)(h:∑i,(g i)^2≤H)(fe:|∑i,f i|≤13/100*E)
 (ge:|∑i,g i|≤13/100*H)(budget:E+H≤(16/100:ℝ)^2):
 ‖((signedRemainder b (X/mass j.val)
 (if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ)) s (mass j.val) f g:ℝ):ℂ)‖
 ≤(Beta.Bhat b:ℝ)/(b.factorial:ℝ):=by
 have p:=original_tail j box shape b (by omega)
 have cb:=two_motion b (by omega) _ _ f g zp wp fl gl e h fe ge budget
 unfold signedRemainder
 simpa only[add_zero] using Kernel.assemble_source b _ 0 _
   (by rw[abs_mul,abs_of_nonneg (Nat.cast_nonneg _)];exact p)
   (by simp only[abs_zero];positivity)
   (by rw[abs_div,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) b.factorial)];exact div_le_div_of_nonneg_right cb (Nat.cast_nonneg _))
#print axioms full_power_bound
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
