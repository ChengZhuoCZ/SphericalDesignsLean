import SphericalDesigns.MeridionalVanishing
import SphericalDesigns.WindTail.FieldNorm
import SphericalDesigns.WindMasks.Meridian
namespace SphericalDesigns.Mask.Tail
open Real Finset Coefficients SphericalDesigns.Polar Construction.MeridianFourier
noncomputable section
set_option maxHeartbeats 1500000
/-- Remove the apparent pole using its precise degree (length minus one),
not length. This last single power matters when m=310. -/
theorem lower_order (p:ZWord)(c:ℝ)(d n:ℕ)(dp:0<d)(budget:d+p.length≤n+1):
 ∃R:ℝ→ℝ,ContDiff ℝ ⊤ R ∧ ∀s,eval (c/s) p*s^n=s^d*R s:=by
 induction p generalizing n with
 |nil=>exact ⟨fun _=>0,contDiff_const,fun s=>by simp[eval]⟩
 |cons h t ih=>
   simp only[List.length_cons] at budget
   have dn:d≤n:=by omega
   have eq(s:ℝ):s^n=s^d*s^(n-d):=by rw[←pow_add,Nat.add_sub_of_le dn]
   cases t with
   |nil=>
    refine ⟨fun s=>(h:ℝ)*s^(n-d),by fun_prop,?_⟩
    intro s;simp only[eval,mul_zero,add_zero];rw[eq];ring
   |cons b u=>
    have nt:1<n:=by simp only[List.length_cons] at budget;omega
    obtain ⟨R,Rd,Rmatch⟩:=ih (n-1) (by omega)
    refine ⟨fun s=>(h:ℝ)*s^(n-d)+c*R s,by fun_prop,?_⟩
    intro s
    change ((h:ℝ)+c/s*eval (c/s) (b::u))*s^n=_
    have cut:(c/s*eval (c/s) (b::u))*s^n=c*(eval (c/s) (b::u)*s^(n-1)):=by
     by_cases hz:s=0
     · subst s;simp[zero_pow (by omega:n≠0),zero_pow (by omega:n-1≠0)]
     · have e:s^n=s^(n-1)*s:=by rw[←pow_succ,show n-1+1=n by omega]
       rw[e];field_simp <;>ring
    rw[add_mul,cut,Rmatch s,eq];ring
@[local fun_prop] lemma poly_smooth (p:Polynomial ℝ):ContDiff ℝ ⊤ (fun t=>p.eval t):=by
 induction p using Polynomial.induction_on' with
 |add p q hp hq=>simpa only[Polynomial.eval_add] using hp.add hq
 |monomial n a=>simp only[Polynomial.eval_monomial];fun_prop
lemma raw_smooth (m l:ℕ):ContDiff ℝ ⊤ (fun z=>rawWave m l (cos z)):=by unfold rawWave;fun_prop
def bareN(r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):ℝ:=
 ∑i,a i*gradNorm (r+2) i*((r+2:ℝ)*cos t*rawWave (r+2) (r+2+i) (cos t)-
 (sin t)^2*rawWave (r+3) (r+2+i) (cos t))
def bareE(r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):ℝ:=
 ∑i,a i*gradNorm (r+2) i*(r+2:ℝ)*rawWave (r+2) (r+2+i) (cos t)
lemma factor_fields(r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):
 Nsum r k a t=(sin t)^(r+1)*bareN r k a t ∧ Esum r k a t=(sin t)^(r+1)*bareE r k a t:=by
 constructor <;> simp only[Nsum,Esum,north_site,east_site,ph,pg,bareN,bareE,mul_sum]
 all_goals apply sum_congr rfl;intro i _;rw[pow_succ];ring
/-- Section 38: the unrounded scalar cutoff times either component of the
actual spherical gradient loses at most 150 angular vanishing orders. -/
theorem scalar_vanishing {r k L j:ℕ}(hi:310≤r+2)(jb:j<159)(a:Fin (k+1)→ℝ)(b:Bool)(y:ℝ)(pole:sin (y/L)=0):
 iteratedDeriv j (fun z=>Bwin (xScale (r+2) L z)*scaledField L (if b then Esum r k a else Nsum r k a) z) y=0:=by
 have len:mbase.length=151:=by decide +kernel
 obtain ⟨R,Rs,Re⟩:=lower_order mbase ((r+2:ℝ)/L) 159 (r+1) (by norm_num) (by rw[len];omega)
 let T:=fun z:ℝ=>if b then bareE r k a z else bareN r k a z
 have tc:ContDiff ℝ ⊤ T:=by
   cases b <;>simp only[T,ite_false,Bool.false_eq_true,ite_true,bareN,bareE,rawWave] <;>fun_prop
 let G:=fun z:ℝ=>R (sin (z/L))*T (z/L)/((den:ℝ)*L)
 have smooth:ContDiff ℝ ⊤ G:=by dsimp[G];fun_prop
 have same:(fun z=>Bwin (xScale (r+2) L z)*scaledField L (if b then Esum r k a else Nsum r k a) z)=
     fun z=>sin (z/L)^159*G z:=by
   funext z
   have ir:(r+2:ℝ)/((L:ℝ)*sin (z/L))=(r+2:ℝ)/L/sin (z/L):=by ring
   have f: (if b then Esum r k a else Nsum r k a) (z/L)=sin (z/L)^(r+1)*T (z/L):=by
    cases b
    · exact (factor_fields ..).1
    · exact (factor_fields ..).2
   dsimp only[Bwin,xScale,wScale,scaledField,G]
   rw[ir,f]
   linear_combination (T (z/L)/((den:ℝ)*L))*Re (sin (z/L))
 rw[same]
 exact factor_vanish j 159 (by fun_prop) smooth y pole jb
#print axioms scalar_vanishing
end
end SphericalDesigns.Mask.Tail
