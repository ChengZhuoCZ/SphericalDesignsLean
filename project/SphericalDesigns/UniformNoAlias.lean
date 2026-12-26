import SphericalDesigns.UniformSinc
import SphericalDesigns.ResidueParseval
namespace SphericalDesigns.Construction.FiniteBand
noncomputable section
open Finset Real SphereCert.Support

/-- A frequency in the actual finite polynomial is isolated as soon as
q≥L+|m|, including exact equality; arbitrary frequencies outside the
harmonic truncation are never inserted into its residue class. -/
lemma isolated {L q:ℕ}{m k:ℤ}(hk:|k|<(L:ℤ))(hq:(L:ℤ)+|m|≤q)
    (eq:(k:ZMod q)=(m:ZMod q)) : k=m:=by
  have d: (q:ℤ)∣ m-k :=(ZMod.intCast_eq_intCast_iff_dvd_sub k m q).mp eq
  have p:=Int.eq_zero_of_abs_lt_dvd d ((abs_sub m k).trans_lt (show |m|+|k| < q by linarith))
  omega

lemma residue_value {L q:ℕ}{ι:Type*}[Fintype ι](m:ι→ℤ)(inj:Function.Injective m)
    (band:∀j,|m j|<(L:ℤ))(a:ι→ℂ)(i:ι)(hq:(L:ℤ)+|m i|≤q) :
    ∑j∈univ.filter (fun j=>(m j:ZMod q)=(m i:ZMod q)),a j=a i:=by
  classical
  have f:univ.filter (fun j=>(m j:ZMod q)=(m i:ZMod q))={i}:=by
    ext j;simp only[mem_filter,mem_univ,true_and,mem_singleton]
    exact ⟨fun e=>inj (isolated (band j) hq e),fun e=>by subst j;rfl⟩
  simp[f]

/-- The whole contribution of that unaliased mode is available, not the
0.60 budget used for potentially aliased modes. -/
theorem full_mode_energy {L q:ℕ}[NeZero q]{ι:Type*}[Fintype ι](m:ι→ℤ)
    (inj:Function.Injective m)(band:∀j,|m j|<(L:ℤ))(a:ι→ℂ)(i:ι)
    (hq:(L:ℤ)+|m i|≤q):
    (q:ℝ)*‖a i‖^2≤∑j:ZMod q,‖∑k:ι,a k*ZMod.stdAddChar ((m k:ZMod q)*j)‖^2:=by
  classical
  rw[sampled_ring_energy]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have h:=Finset.single_le_sum (s:=univ) (f:=fun r:ZMod q=>‖∑k∈univ.filter (fun k=>(m k:ZMod q)=r),a k‖^2)
    (fun r _=>sq_nonneg _) (mem_univ (m i:ZMod q))
  simpa only [residue_value m inj band a i hq] using h

private lemma sin54 : (379/400:ℝ)<sin (5/4:ℝ):=by
  have p:=sinCos_dyadic_error (n:=19) (B:=10000) (x:=5/4)
    (by norm_num) (by norm_num) (by decide) (by decide)
  have b:=(abs_le.mp p.1).1
  norm_num[polyReal,trigSigns,Finset.sum_range_succ,Nat.factorial] at b
  linarith

lemma chord54 {x:ℝ}(hx:0≤x)(hu:x≤5/4): (379/500:ℝ)*x≤sin x:=by
  let v:=x/(5/4)
  have vl:0≤v:=by dsimp[v];positivity
  have vh:v≤1:=by dsimp[v];linarith
  have h:=strictConcaveOn_sin_Icc.concaveOn.2 (x:=(0:ℝ)) (y:=5/4) ⟨le_rfl,pi_pos.le⟩
    ⟨by norm_num,by linarith[pi_gt_three]⟩ (sub_nonneg.mpr vh) vl (sub_add_cancel 1 v)
  change (1-v)*sin 0+v*sin (5/4)≤sin ((1-v)*0+v*(5/4)) at h
  simp only[sin_zero,mul_zero,zero_add] at h
  have e:v*(5/4)=x:=by dsimp[v];ring
  rw[e] at h
  have t:=mul_le_mul_of_nonneg_left sin54.le vl
  dsimp[v] at t h;linarith

/-- Uniformly for 950≤L≤999, every two-polygon level whose polar
distance index is ≥198 has individual population above L+309.
Here H=h/4 and c is the scaled nearest-pole colatitude; the displayed
input inequality for q is precisely the nominal mass rounding loss of 1. -/
theorem central_population {L q d:ℕ}{h:ℝ}
    (lo:950≤L)(hi:L≤999)(idx:198≤d)
    (hl:5929/1000≤h)(hu:h≤5941/1000)
    (heq:h*((d:ℝ)+3/4)/(L:ℝ)≤π/2)
    (count:(L:ℝ)^2*sin (h/(4*L))*sin (h*((d:ℝ)+3/4)/L)-1≤(q:ℝ)):
    (L:ℤ)+309≤q:=by
  have d':(198:ℝ)≤d:=by exact_mod_cast idx
  have l:(950:ℝ)≤L:=by exact_mod_cast lo
  have top:(L:ℝ)≤999:=by exact_mod_cast hi
  have lp:0<(L:ℝ):=by linarith
  have h0:0<h:=by linarith
  have y: (1178:ℝ)≤h*(d+3/4):=by nlinarith[mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr d')]
  have xp:0<1178/(L:ℝ):=by positivity
  have xu:1178/(L:ℝ)≤5/4:=(div_le_iff₀ lp).mpr (by linarith)
  have b:=sin_le_sin_of_le_of_le_pi_div_two (by linarith[pi_pos]:-(π/2)≤1178/(L:ℝ)) heq
    (div_le_div_of_nonneg_right y lp.le)
  have bb:= (chord54 xp.le xu).trans b
  have sp:0<h/(4*(L:ℝ)):=by positivity
  have su:h/(4*(L:ℝ))≤1/500:=(div_le_iff₀ (by positivity)).mpr (by linarith)
  have st:=sin_gt_sub_cube sp (by linarith)
  have sq:(h/(4*(L:ℝ)))^2 ≤ (1/500:ℝ)^2:=sq_le_sq₀ sp.le (by norm_num) |>.mpr su
  have sb:999/1000*(h/(4*(L:ℝ)))≤sin (h/(4*(L:ℝ))):=by
    nlinarith[mul_le_mul_of_nonneg_left sq sp.le]
  have factor:=mul_le_mul sb bb (by positivity) (le_trans (by positivity) sb)
  have ff:=mul_le_mul_of_nonneg_left factor (sq_nonneg (L:ℝ))
  have fx:(L:ℝ)^2*(999/1000*(h/(4*L))*(379/500*(1178/L))) = (999/1000)*(h/4)*(379/500)*1178:=by field_simp <;> ring
  rw[fx] at ff
  have g:(L:ℝ)+309≤q:=by nlinarith
  exact_mod_cast g

lemma overlap_indices {n d:ℕ}(hn:502≤n)(hd:d<n)(e:n-1-d<304)(s:d<214):198≤d:=by omega

end
end SphericalDesigns.Construction.FiniteBand
