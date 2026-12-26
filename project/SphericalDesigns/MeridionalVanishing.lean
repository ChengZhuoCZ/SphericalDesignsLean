import SphericalDesigns.BandChangeOfBasis
import SphericalDesigns.MeridionalBernstein
namespace SphericalDesigns.Construction.MeridianFourier
open Set Real MeasureTheory Polar
open scoped Polynomial
noncomputable section
private lemma smooth_polynomial (p:ℝ[X]):ContDiff ℝ ⊤ (fun y=>p.eval y):=by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simpa only[Polynomial.eval_add] using hp.add hq
  | monomial n a => simp only[Polynomial.eval_monomial];fun_prop

/-- Each differentiation uses up at most one copy of a smooth factor
vanishing at the point. No analyticity or formal-series identification needed. -/
theorem factor_vanish (j k:ℕ){F G:ℝ→ℝ}(f:ContDiff ℝ ⊤ F)(g:ContDiff ℝ ⊤ G)
   (x:ℝ)(z:F x=0)(jk:j<k):
    iteratedDeriv j (fun y=>F y^k*G y) x=0:=by
  induction j generalizing G k with
  | zero => simp[z,ne_of_gt jk]
  | succ j ih =>
    cases k with
    | zero => omega
    | succ k =>
      let H:=fun u:ℝ=>((k+1:ℕ):ℝ)*deriv F u*G u+F u*deriv G u
      have df:ContDiff ℝ ⊤ (deriv F):=f.deriv'
      have dg:ContDiff ℝ ⊤ (deriv G):=g.deriv'
      have h:ContDiff ℝ ⊤ H:=by dsimp[H];fun_prop
      have der:deriv (fun y=>F y^(k+1)*G y)=(fun y=>F y^k*H y):=by
        ext y
        have f':=f.differentiable (by simp) y;have g':=g.differentiable (by simp) y
        have d:=((f'.hasDerivAt.pow (k+1)).mul g'.hasDerivAt).deriv
        change deriv (F^(k+1)*G) y=_
        dsimp[H];rw[d];simp only[Pi.pow_apply,Nat.add_sub_cancel,pow_succ];ring
      rw[iteratedDeriv_succ',der,ih k h (by omega)]

def nativeEast (m k:ℕ)(v:Fin (k+1)→ℝ)(L:ℝ)(y:ℝ):ℝ:=
    (m+1:ℕ)*(sin (y/L))^m*(channelPoly (m+1) k v).eval (cos (y/L))
def nativeNorth (m k:ℕ)(v:Fin (k+1)→ℝ)(L:ℝ)(y:ℝ):ℝ:=
    deriv (channel (m+1) k v) (y/L)
lemma north_eval (m k:ℕ)(v:Fin (k+1)→ℝ)(L y:ℝ):
    nativeNorth m k v L y=∑i,v i*northCol (m+1) i (y/L):=(channel_north ..).deriv
lemma east_eval {m k:ℕ}(v:Fin (k+1)→ℝ){L y:ℝ}(non:sin (y/L)≠0):
    nativeEast m k v L y=∑i,v i*eastCol (m+1) i (y/L):=by
  rw[channel_east,channel_poly];dsimp[nativeEast];rw[pow_succ];field_simp <;> ring
lemma vanish_native_east (m k j:ℕ)(v:Fin (k+1)→ℝ)(L x:ℝ)(zero:sin (x/L)=0)(h:j<m):
    iteratedDeriv j (nativeEast m k v L) x=0:=by
  let G:=fun y:ℝ=>((m+1:ℕ):ℝ)*(channelPoly (m+1) k v).eval (cos (y/L))
  have eq:nativeEast m k v L=(fun y=>sin (y/L)^m*G y):=by ext y;unfold nativeEast G;ring
  have g:ContDiff ℝ ⊤ G:=by
    have a:ContDiff ℝ ⊤ (fun x:ℝ=>(channelPoly (m+1) k v).eval x):=smooth_polynomial _
    dsimp[G];apply contDiff_const.mul;exact a.comp (by fun_prop)
  rw[eq];exact factor_vanish j m (by fun_prop) g x zero h

lemma vanish_native_north (m k j:ℕ)(v:Fin (k+1)→ℝ){L x:ℝ}(lp:0<L)(zero:sin (x/L)=0)(h:j<m):
    iteratedDeriv j (nativeNorth m k v L) x=0:=by
  have eq:nativeNorth m k v L=(fun x=>deriv (channel (m+1) k v) (L⁻¹*x)):=by
    ext x;dsimp[nativeNorth];congr 1;ring
  let G:=fun y:ℝ=>(channelPoly (m+1) k v).eval (cos y)
  have g:ContDiff ℝ ⊤ G:=(smooth_polynomial _).comp contDiff_cos
  have e: channel (m+1) k v=(fun θ=>sin θ^(m+1)*G θ):=funext (fun x=>channel_poly (m+1) k v x)
  have derivSmooth:ContDiff ℝ (j:ℕ) (deriv (channel (m+1) k v)):=by
    have a:ContDiff ℝ ⊤ (channel (m+1) k v):=by rw[e];fun_prop
    exact (a.deriv' (n:=⊤)).of_le (by simp)
  have vanish:=factor_vanish (j+1) (m+1) contDiff_sin g (x/L) zero (by omega)
  rw[←e,iteratedDeriv_succ'] at vanish
  rw[eq,iteratedDeriv_comp_const_mul derivSmooth]
  simp only[show L⁻¹*x=x/L by ring,vanish,mul_zero]
end
end SphericalDesigns.Construction.MeridianFourier
