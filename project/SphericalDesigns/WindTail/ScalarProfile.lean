import SphericalDesigns.WindTail.ParityProfile
import SphericalDesigns.WindTail.PolarPolys
namespace SphericalDesigns.Mask.Tail
open Real Finset Coefficients SphericalDesigns.Polar SphericalDesigns.Construction.MeridianFourier Polynomial
open scoped Polynomial
noncomputable section
set_option maxHeartbeats 1100000
def scalarProfile(r k L:ℕ)(a:Fin (k+1)→ℝ)(b:Bool)(z:ℝ):ℝ:=
 Bwin (xScale (r+2) L z)*scaledField L (if b then Esum r k a else Nsum r k a) z
theorem scalar_representation {r k L:ℕ}(top:r+2+k<L)(mass:310≤r+2)(a:Fin (k+1)→ℝ)(b:Bool):
 ∃A:ℕ→ℝ,(sineParity (r+1)=true→A 0=0) ∧ scalarProfile r k L a b=profile (sineParity (r+1)) L L A:=by
 let p:=channelPoly (r+2) k a
 let q:ℝ[X]:=if b then C (r+2:ℝ)*p else northPolynomial (r+2) p
 have d:q.natDegree≤k+1:=by
   have nd:=channel_degree (r+2) k a
   change p.natDegree≤k at nd
   cases b
   · exact north_degree p nd _
   · have qd:=natDegree_mul_le (p:=C (r+2:ℝ)) (q:=p)
     simp only[natDegree_C,zero_add] at qd
     exact qd.trans (by omega)
 have ln:mbase.length<r+1:=by
   have H:mbase.length=151:=by decide +kernel
   rw[H];omega
 let raw:=rawMasked ((r+2:ℝ)/L) (r+1) mbase q
 have ht:raw∈trigSpan (sineParity (r+1)) (r+1+(k+1)):=mask_pure _ _ _ _ d ln
 let t:ℝ:=1/((den:ℝ)*L)
 obtain ⟨A,ha,he⟩:=physical_representation (L:=L) ((trigSpan (sineParity (r+1)) (r+1+(k+1))).smul_mem t ht) (by omega)
 refine ⟨A,ha,?_⟩;rw[←he];funext z
 have e:(if b then Esum r k a else Nsum r k a) (z/L)=sin (z/L)^(r+1)*q.eval (cos (z/L)):=by
   cases b
   · exact (polar_polynomials r k a _).1
   · exact (polar_polynomials r k a _).2
 simp only[scalarProfile,scaledField,e,Bwin,xScale,wScale,Pi.smul_apply,smul_eq_mul,raw,rawMasked,t]
 rw[show (r+2:ℝ)/L/sin (z/L)=(r+2:ℝ)/((L:ℝ)*sin (z/L)) by ring]
 ring
theorem scalar_bernstein {r k L:ℕ}(top:r+2+k<L)(mass:310≤r+2)(a:Fin (k+1)→ℝ)(b:Bool)(p:ℕ)(y:ℝ):
 (iteratedDeriv p (scalarProfile r k L a b) y)^2≤2/π*(∫z in (0:ℝ)..π*L,(scalarProfile r k L a b z)^2):=by
 obtain ⟨A,z,e⟩:=scalar_representation top mass a b;rw[e]
 exact bernstein _ L p (by omega) A z _
#print axioms scalar_bernstein
end
end SphericalDesigns.Mask.Tail
