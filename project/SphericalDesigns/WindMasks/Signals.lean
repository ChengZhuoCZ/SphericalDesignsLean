import SphericalDesigns.WindMasks.Meridian
import SphericalDesigns.WindowFiber.Continuous
namespace SphericalDesigns.Mask
open SphericalDesigns.Construction.MeridianFourier SphericalDesigns.Wind Real Finset Complex
open scoped Polynomial
noncomputable section
set_option maxHeartbeats 900000
lemma Mplus{L:ℕ}(A B:Frequencies L→ℂ)(y:ℝ):
 modeFun (A+B) y=modeFun A y+modeFun B y:=by simp[modeFun,add_mul,Finset.sum_add_distrib]
lemma Mlinear{L:ℕ}(a:ℂ)(A:Frequencies L→ℂ)(y:ℝ):
 modeFun (a•A) y=a*modeFun A y:=by simp[modeFun,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_assoc]
lemma Mdelta{L:ℕ}(i:Frequencies L)(a:ℂ)(y:ℝ):
 modeFun (Pi.single i a) y=a*Xchar (valK i) y:=by
 unfold modeFun
 rw[sum_eq_single i];simp;intro j _ d;simp[Pi.single_eq_of_ne d];simp
def band(L:ℕ):Submodule ℝ (ℝ→ℝ) where
 carrier:={f|∃A:Frequencies L→ℂ,∀y,modeFun A y=(f (y/L):ℂ)}
 zero_mem':=⟨0,by simp[modeFun]⟩
 add_mem':=by rintro f g ⟨A,hA⟩ ⟨B,hB⟩;exact ⟨A+B,fun y=>by rw[Mplus,hA,hB];simp⟩
 smul_mem':=by rintro a f ⟨A,hA⟩;exact ⟨(a:ℂ)•A,fun y=>by rw[Mlinear,hA];simp⟩
lemma char_true(u y:ℝ):Xchar u y=(Real.cos (u*y):ℂ)+(Real.sin (u*y):ℂ)*I:=by
 change Complex.exp _=_
 rw[show (u:ℂ)*I*(y:ℂ)=((u*y:ℝ):ℂ)*I by push_cast;ring,Complex.exp_mul_I];simp
lemma generator_band {L j:ℕ}(h:j≤L)(b:Bool):phi b j∈band L:=by
 let pos:Frequencies L:=⟨L+j,by omega⟩
 let neg:Frequencies L:=⟨L-j,by omega⟩
 have p:valK pos=(j:ℝ)/L:=by simp[valK,signedK,pos]
 have q:valK neg=-((j:ℝ)/L):=by simp only[valK,signedK,neg,Nat.cast_sub h,Int.cast_sub,Int.cast_natCast];ring
 let P:ℂ:=if b then -I/2 else 1/2
 let N:ℂ:=if b then I/2 else 1/2
 refine ⟨Pi.single pos P + Pi.single neg N,?_⟩
 intro y
 rw[Mplus,Mdelta,Mdelta,p,q,char_true,char_true]
 have a:(j:ℝ)/L*y=(j:ℝ)*(y/L):=by ring
 simp only[neg_mul,Real.cos_neg,Real.sin_neg,ofReal_neg,a]
 cases b <;>simp only[phi,wave,P,N,Int.cast_natCast,Bool.false_eq_true,ite_false,ite_true]
 <;> ring_nf <;> simp[Complex.I_sq]
theorem mixed_to_signal{n L:ℕ}(h:n≤L){f:ℝ→ℝ}(mf:f∈mixed n):
 ∃A:Frequencies L→ℂ,∀y,modeFun A y=(f (y/L):ℂ):=by
 have e(b:Bool):trigSpan b n≤band L:=by
  rw[trigSpan,Submodule.span_le];rintro _ ⟨v,rfl⟩
  exact generator_band ((Nat.le_of_lt_succ v.isLt).trans h) _
 exact (sup_le (e false) (e true) : mixed n≤band L) mf
#print axioms mixed_to_signal
end
end SphericalDesigns.Mask
