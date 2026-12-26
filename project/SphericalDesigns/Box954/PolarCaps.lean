import SphericalDesigns.Box954.SineLanes
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real SphericalDesigns.Polar
noncomputable section
private lemma sine_cubic {x:ℝ}(xp:0≤x): x-x^3/6≤sin x:=by
 let f:=fun z:ℝ=>sin z-z+z^3/6
 have df(z:ℝ):HasDerivAt f (cos z-1+3*z^2/6) z:=by
   dsimp[f];convert ((hasDerivAt_sin z).sub (hasDerivAt_id z)).add (((hasDerivAt_id z).pow 3).div_const 6) using 1 <;>simp <;>ring
 have mo:Monotone f:=monotone_of_deriv_nonneg (fun z=>(df z).differentiableAt) (fun z=>by rw[(df z).deriv];linarith only[one_sub_sq_div_two_le_cos (x:=z)])
 have h:=mo xp
 dsimp[f] at h;norm_num at h;linarith only[h]
private lemma half_box {x lo hi:ℝ}(low:lo≤x)(high:x≤hi)(lp:0≤lo)(a:0≤lo/2-(hi/2)^3/6):
 (lo/2-(hi/2)^3/6)^2≤(1-cos x)/2 ∧ (1-cos x)/2≤(hi/2)^2:=by
 have xc:0≤x/2:=by linarith only[lp,low]
 have l:=sine_cubic xc
 have c:=pow_le_pow_left₀ xc (show x/2≤hi/2 by linarith only[high]) 3
 have lb:lo/2-(hi/2)^3/6≤sin (x/2):=by linarith only[c,l,low]
 have ub:sin (x/2)≤hi/2:=by linarith only[sin_le xc,high]
 rw[cosDoubleHalf x]
 constructor
 · nlinarith only[(sq_le_sq₀ a (a.trans lb)).mpr lb]
 · nlinarith only[(sq_le_sq₀ (a.trans lb) (by linarith only[high,xc])).mpr ub]

theorem trueCap6(j:Fin 504){u:ℝ}(hu:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))(hd:level j.val=6):
 1770/4194304≤(1-cos (localPhi j u))/2 ∧ (1-cos (localPhi j u))/2≤1937/4194304:=by
 have t:=angle_enclosed j hu
 rw[hd] at t
 have v:=half_box t.1 t.2 (by norm_num[ln,hn,tol,pivot,cn,denom]) (by norm_num[ln,hn,tol,pivot,cn,denom])
 exact ⟨le_trans (by norm_num[ln,hn,tol,pivot,cn,denom]) v.1,le_trans v.2 (by norm_num[ln,hn,tol,pivot,cn,denom])⟩
#print axioms trueCap6

theorem trueCap7(j:Fin 504){u:ℝ}(hu:|u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))(hd:level j.val=7):
 2347/4194304≤(1-cos (localPhi j u))/2 ∧ (1-cos (localPhi j u))/2≤2539/4194304:=by
 have t:=angle_enclosed j hu
 rw[hd] at t
 have v:=half_box t.1 t.2 (by norm_num[ln,hn,tol,pivot,cn,denom]) (by norm_num[ln,hn,tol,pivot,cn,denom])
 exact ⟨le_trans (by norm_num[ln,hn,tol,pivot,cn,denom]) v.1,le_trans v.2 (by norm_num[ln,hn,tol,pivot,cn,denom])⟩
#print axioms trueCap7
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
