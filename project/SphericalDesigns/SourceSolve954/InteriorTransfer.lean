import SphericalDesigns.SourceSolve954.ExteriorMask
import SphericalDesigns.SourceSolve954.BodyReal
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Full
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 800000
def pitch954:ℝ:=2*π*954/1009
def stage(k:ℤ)(p:ℝ):ℂ:=Complex.exp (I*(((k:ℝ)/954*(pitch954*(p+3/4)):ℝ):ℂ))
def gridPhase(k:ℤ)(z:ZMod 1009):ℂ:=stage k 0*chi954 k z
lemma grid_at_int(k p:ℤ):gridPhase k (p:ZMod 1009)=stage k (p:ℝ):=by
 rw[gridPhase,chi_int];unfold stage phase freq;rw[←Complex.exp_add];congr 1;unfold pitch954;push_cast;ring
lemma grid_at_nat(k:ℤ)(p:ℕ):gridPhase k (p:ZMod 1009)=stage k (p:ℝ):=by
 simpa only[Int.cast_natCast] using grid_at_int k (p:ℤ)
lemma grid_at_val(k:ℤ)(z:ZMod 1009):gridPhase k z=stage k (z.val:ℝ):=by
 simpa only[ZMod.natCast_zmod_val] using grid_at_nat k z.val
def obs(k:ℤ)(z:ZMod 1009)(X Y:ℂ):ℝ:=
 (gridPhase k z*(I*(((k:ℝ)/954:ℝ):ℂ))*linFrequency (1/2) ((k:ℝ)/954) X Y).re
lemma obs_add(k:ℤ)(z:ZMod 1009)(X Y V W:ℂ):
 obs k z (X+V) (Y+W)=obs k z X Y+obs k z V W:=by
 unfold obs;rw[←Complex.add_re];congr 1;unfold linFrequency;ring
lemma character_congr{k:ℤ}(band:-953≤k∧k≤953)(z:ZMod 1009):
 chi954 k z=chi954 (center954 k) z:=by
 have h:=congrArg (fun n:ℤ=>(n:ZMod 1009)) ((centered954 band).2.2)
 have e:(k:ZMod 1009)=(center954 k:ZMod 1009):=by simpa [show (1009:ZMod 1009)=0 by decide] using h
 unfold chi954;rw[e]
lemma grid_observable(k:ℤ)(band:-953≤k∧k≤953)(X Y:ZMod 1009→ℂ):
 (∑z:ZMod 1009,obs k z (X z) (Y z))=
 (stage k 0*(I*(((k:ℝ)/954:ℝ):ℂ))* linFrequency (1/2) ((k:ℝ)/954)
    (read954 (center954 k) X) (read954 (center954 k) Y)).re:=by
 unfold obs gridPhase;rw[←Complex.re_sum]
 congr 1;unfold linFrequency read954
 rw[Finset.mul_sum,Finset.mul_sum,←sum_add_distrib,Finset.mul_sum]
 apply sum_congr rfl;intro z _;rw[character_congr band z];ring
lemma exterior_re(k:ℤ)(p:Fin 505)(X Y:ℝ):
 obs k (outerBin p) (X:ℂ) (Y:ℂ)=
 (stage k (p.val:ℝ)*(I*(((k:ℝ)/954:ℝ):ℂ))*BoxFFT.phiP ((k:ℝ)/1009)*
     reflected (1/2) ((k:ℝ)/954) X Y).re:=by
 have q:((outerBin p):ZMod 1009)=((-(p.val:ℤ)-1:ℤ):ZMod 1009):=by
  have z:=fold_congr true p
  have eq:=negbin_congr (gaugeIx true p)
  have ss:site (gaugeIx true p)=p.val:=(given_inverse ..).2
  rw[ss] at eq
  exact z.symm.trans ((ZMod.intCast_eq_intCast_iff_dvd_sub (-(p.val:ℤ)-1) _ 1009).mpr eq).symm
 unfold obs
 rw[q,grid_at_int]
 have s:=sphere_reflection (1/2) ((k:ℝ)/954) pitch954 X Y ((k:ℝ)/1009) (p.val:ℝ) (by unfold pitch954;ring)
 dsimp only at s
 convert s using 1
 unfold stage;push_cast;rw[show (pitch954:ℂ)*(-(p.val:ℂ)-1+3/4)= -((pitch954:ℂ)*((p.val:ℂ)+1/4)) by ring]
theorem body_observed(v:Node→ℝ){k:ℤ}(band:-953≤k∧k≤953):
 (∑z:ZMod 1009,obs k z (body true z.val v) (body false z.val v))=
 ∑p:Fin 505,obs k (outerBin p) (gaugeVal true v p:ℂ) (gaugeVal false v p:ℂ):=by
 rw[grid_observable k band, true_gauge_read v band,Finset.mul_sum,Complex.re_sum]
 apply sum_congr rfl;intro p _
 rw[exterior_re,←grid_at_nat k p.val]
 unfold gridPhase;rw[←character_congr band]
 congr 1;ring
/-- No gauge changes any original physical cosine: for an arbitrary actual
complex word take its REAL parts, solve the true exterior linear problem,
then the action over exactly 504 physical sites equals its full true cyclic
action. The full nonlinear motion may be used as the word. -/
theorem true_replacement(src:Bool→ZMod 1009→ℂ)(v:Node→ℝ)
 (sol:∀i,trueOperator 4 v i=sgn i*(src (sector i) (negbin i:ZMod 1009)).re)
 {k:ℤ}(band:-953≤k∧k≤953):
 (∑j:Fin 504,obs k (j.val:ZMod 1009)
    (((src true j.val).re+(body true j.val v).re:ℝ):ℂ)
    (((src false j.val).re+(body false j.val v).re:ℝ):ℂ))=
 ∑z:ZMod 1009,obs k z ((src true z).re:ℂ) ((src false z).re:ℂ):=by
 have H:=body_observed v band
 rw[split_true_bins] at H
 simp_rw[complete_exterior src v sol,Complex.ofReal_add,true_body_real,obs_add] at H
 rw[sum_add_distrib] at H
 rw[split_true_bins]
 simp_rw[Complex.ofReal_add,true_body_real,obs_add]
 rw[sum_add_distrib]
 have hi(j:Fin 504):(j.val:ZMod 1009).val=j.val:=ZMod.val_natCast_of_lt (by omega)
 have ho (p:Fin 505):ZMod.val (n:=1009) (outerBin p)=(outerBin p).val:=rfl
 simp only[hi,ho] at H
 linarith only[H]
#print axioms true_replacement
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
