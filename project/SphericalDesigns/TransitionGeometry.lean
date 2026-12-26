import SphericalDesigns.TransitionMass
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
namespace SphericalDesigns.Construction.Transition.Geom
noncomputable section
open Real Set
theorem sin_after_cubic {x:ℝ}(h:0≤x):x-x^3/6≤sin x:=by
  let f (z:ℝ):ℝ:=sin z-z+z^3/6
  have drv (z:ℝ):HasDerivAt f (cos z-1+z^2/2) z:=by
    convert ((hasDerivAt_sin z).sub (hasDerivAt_id z)).add (((hasDerivAt_id z).pow 3).div_const 6) using 1
    dsimp;ring
  have mono:Monotone f:=monotone_of_deriv_nonneg (fun z=>(drv z).differentiableAt) (fun z=>by
    rw[(drv z).deriv]; linarith [Real.one_sub_sq_div_two_le_cos (x:=z)])
  have hf:=mono h
  dsimp[f] at hf;simp only[sin_zero,sub_zero,zero_pow (by decide:3≠0),zero_div,add_zero] at hf;linarith

def site (d:ℕ):ℚ:=d+3/4
def minH:ℚ:=5929/1000
def maxH:ℚ:=5941/1000
def adjust (d:ℕ):ℚ:=if d=21 then 11/2 else 2
def nominalLow (d:ℕ):ℚ:=
  minH^2*site d/2*
   (1-(maxH/(4*950))^2/6)*
   (1-(maxH*site d/950)^2/6)
def integerLow (d:ℕ):ℤ:=⌊nominalLow d-adjust d⌋

/-- Integral lower enclosure for the clipped mass at a non-prescribed ring.
Given the actual h,L and the rounding tolerance, this is valid at every d≤125
without any trigonometric table or Arb output. -/
theorem lower_mass {H L m:ℝ}(d:ℕ)(hd:d≤125)(hh:(minH:ℝ)≤H)(hu:H≤(maxH:ℝ))
    (hL:950≤L)
    (round:2*L^2*sin (H/(4*L))*sin (H*(site d:ℝ)/L)-adjust d≤m):
    (integerLow d:ℝ)≤m:=by
  have pL:0<L:=by linarith
  have pH:0<H:=by norm_num [minH] at hh;linarith
  have sp:0<(site d:ℝ):=by norm_num [site];positivity
  have sm:(site d:ℝ)≤126:=by
    have s:(d:ℝ)≤125:=by exact_mod_cast hd
    norm_num [site];linarith
  let x:=H/(4*L)
  let y:=H*(site d:ℝ)/L
  let X:ℝ:=maxH/(4*950);let Y:ℝ:=maxH*site d/950
  have xb:x≤X:=by
    dsimp[x,X];apply div_le_div₀ (by norm_num [maxH]) hu (by norm_num) (by linarith)
  have yb:y≤Y:=by
    dsimp[y,Y];apply div_le_div₀ (mul_nonneg (by norm_num [maxH]) sp.le) (mul_le_mul_of_nonneg_right hu sp.le) (by norm_num) hL
  have xp:0≤x:=by dsimp[x];positivity
  have yp:0≤y:=by dsimp[y];positivity
  have Xp:0≤X:=xp.trans xb;have Yp:0≤Y:=yp.trans yb
  have X1:X≤1:=by norm_num[X,maxH]
  have Y1:Y≤1:=by dsimp[Y];norm_num[maxH];linarith
  have fact (a b:ℝ)(ap:0≤a)(ab:a≤b)(bb:b≤1):a*(1-b^2/6)≤sin a:=by
    have d0:= (sq_le_sq₀ ap (ap.trans ab)).mpr ab
    nlinarith only [mul_le_mul_of_nonneg_left d0 ap,sin_after_cubic ap]
  have non (x:ℝ)(xp:0≤x)(x1:x≤1):0≤1-x^2/6:=by nlinarith[(sq_le_sq₀ xp zero_le_one).mpr x1]
  have vx:=non X Xp X1;have vy:=non Y Yp Y1
  have b0:=mul_le_mul (fact _ _ xp xb X1) (fact _ _ yp yb Y1) (mul_nonneg yp vy)
    ((mul_nonneg xp vx).trans (fact _ _ xp xb X1))
  have a0:=mul_le_mul_of_nonneg_left b0 (show 0≤2*L^2 by positivity)
  have id:2*L^2*(x*(1-X^2/6)*(y*(1-Y^2/6)))=(H^2*(site d:ℝ)/2)*(1-X^2/6)*(1-Y^2/6):=by
    dsimp[x,y];field_simp;ring
  rw[id] at a0
  have pref:(minH:ℝ)^2*(site d:ℝ)/2≤H^2*(site d:ℝ)/2:=by
    gcongr <;> norm_num [minH]
  have main:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right pref vx) vy
  have cast:(nominalLow d:ℝ)=((minH:ℝ)^2*(site d:ℝ)/2)*(1-X^2/6)*(1-Y^2/6):=by
    dsimp[nominalLow,X,Y];push_cast;ring
  have fl:(integerLow d:ℝ)≤(nominalLow d:ℝ)-(adjust d:ℝ):=by
    have hf:=Int.floor_le (nominalLow d-adjust d)
    exact_mod_cast hf
  rw[cast] at fl
  change 2*L^2*sin x*sin y-(adjust d:ℝ)≤m at round
  nlinarith only[fl,main,a0,round]
end
end SphericalDesigns.Construction.Transition.Geom
