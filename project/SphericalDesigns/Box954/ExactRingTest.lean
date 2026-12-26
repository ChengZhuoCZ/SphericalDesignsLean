import SphericalDesigns.LatitudeTaylorTest
import SphericalDesigns.Box954.FromCoordinates
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Complex SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1050000
def expOffset{j:Fin 504}(P:AtSite j)(t:ℂ):ℂ:=
 (∑i,Complex.exp (t*((siteZ j P.X+P.s+P.a.δ i:ℝ):ℂ)))+
 (∑i,Complex.exp (t*((siteZ j P.X-P.s+P.b.δ i:ℝ):ℂ)))
def linOffset{j:Fin 504}(P:AtSite j)(t:ℂ):ℂ:=
 let r:ℂ:=(hR:ℝ)
 let z:ℂ:=siteZ j P.X
 let v:ℂ:=siteV j P.X P.Y
 (Complex.exp (t*r)+Complex.exp (t*(-r)))/2+
 (z+2*v)/2*(t*Complex.exp (t*r))+(z-2*v)/2*(t*Complex.exp (t*(-r)))
/-- The full moment remainder has exactly the level's true exponential test as
its sum, for any complex frequency and actual rotated/moved split rings.
This is a literal HasSum identity, not an accuracy/norm estimate. -/
theorem full_exp_moment{j:Fin 504}(P:AtSite j)(t:ℂ):
 HasSum (fun n:ℕ=>t^n*((P.base n+P.moved n:ℝ):ℂ))
 (expOffset P t-(siteMass j:ℂ)*linOffset P t):=by
 let a i:ℝ:=siteZ j P.X+P.s+P.a.δ i
 let b i:ℝ:=siteZ j P.X-P.s+P.b.δ i
 let l:=siteZ j P.X; let v:=siteV j P.X P.Y
 have A:=hasSum_sum (s:=univ) (f:=fun (i:Fin (firstSize j)) (n:ℕ)=>powSource (a i:ℂ) t n)
  (fun i _=>powSource_sum (a i:ℂ) t)
 have B:=hasSum_sum (s:=univ) (f:=fun (i:Fin (secondSize j)) (n:ℕ)=>powSource (b i:ℂ) t n)
  (fun i _=>powSource_sum (b i:ℂ) t)
 have H:=((A.add B).sub ((origin_generating t l v).mul_left (siteMass j:ℂ)))
 convert H using 1
 · funext n
   rw[factor_is_true_moment];push_cast
   simp only[powSource,mul_pow]
   dsimp only[a,b,l,v]
   simp only[Complex.ofReal_add,Complex.ofReal_sub]
   rw[add_div,Finset.sum_div,Finset.sum_div]
   simp only[mul_sub,mul_add,Finset.mul_sum,mul_div_assoc]
   ring
 · unfold expOffset linOffset;dsimp only[a,b,l,v];push_cast;rfl
#print axioms full_exp_moment
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
