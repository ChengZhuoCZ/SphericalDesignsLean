import SphericalDesigns.Box954.PolarShells
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000
theorem physical_primary (m c d:ℕ)(mp:0<m)(lt:m<160)(tg:tag m=d)
 (bound:∀(j:Fin 504){u φ:ℝ}, |u|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ) → level j.val=d →
  (4*(m:ℝ))^2*(∑l∈Ico m 954,‖measuredMode m (l-m) (latlon (phi j (chartSign j u)) φ)‖^2)≤((c:ℝ)/1000000)^2)
 (q:chartCell):
 (∑l∈Ico m 954,‖firstPart q m l‖^2)≤((c:ℝ)/1000000)^2:=by
 have pos:0<(m:ℝ):=Nat.cast_pos.mpr mp
 let B:ℝ:=((c:ℝ)/1000000)^2/(4*(m:ℝ))^2
 have nB:0≤B:=by dsimp[B];positivity
 have eq(l:ℕ):firstPart q m l=∑i:Slot,(firstWeight i m:ℂ)*firstBare q i m l:=by
  apply sum_congr rfl;intro i _
  by_cases h:pop i=m <;> simp[firstWeight,firstBare,h,normalizedLane,mp,mp.ne']
 have each(i:Slot):(∑l∈Ico m 954,‖firstBare q i m l‖^2)≤B:=by
  by_cases h:pop i=m
  · simp only[firstBare,if_pos h]
    have hd:level i.1.val=d:=((first_support i mp lt h).1.trans tg)
    have hP:0<pop i:=h.symm ▸ mp
    apply (le_div_iff₀ (show 0<(4*(m:ℝ))^2 by positivity)).mpr
    rw[mul_comm]
    obtain ⟨j,s⟩:=i;cases s
    · change 0<secondSize j at hP
      have step:=bound j (φ:=anchorAngle (pop (j,false)) (alpha (j,false))) (canonical_band q j (.inr ⟨0,hP⟩)) hd
      simpa only[siteAngle,globalOffset,Bool.false_eq_true,if_false,sub_eq_add_neg] using step
    · change 0<firstSize j at hP
      have step:=bound j (φ:=anchorAngle (pop (j,true)) (alpha (j,true))) (canonical_band q j (.inl ⟨0,hP⟩)) hd
      simpa only[siteAngle,globalOffset,if_true] using step
  · simpa only[firstBare,if_neg h,norm_zero,zero_pow (by decide:2≠0),sum_const_zero] using nB
 simp_rw[eq]
 apply (lane_aggregate _ (fun i=>firstWeight i m) _ each).trans
 have popR:((∑i:Slot,firstWeight i m:ℕ):ℝ)≤4*(m:ℝ):=by exact_mod_cast first_population mp lt
 apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Nat.cast_nonneg _) popR 2) nB).trans_eq
 dsimp[B];field_simp[pos.ne']
theorem order60(q:chartCell): (∑l∈Ico 60 954,‖firstPart q 60 l‖^2)≤(24/1000000:ℝ)^2:=
 physical_primary 60 24 6 (by decide) (by decide) (by decide +kernel) (fun j {u φ} h k=>shell60 j (φ:=φ) h k) q
theorem order68(q:chartCell): (∑l∈Ico 68 954,‖firstPart q 68 l‖^2)≤(8/1000000:ℝ)^2:=
 physical_primary 68 8 7 (by decide) (by decide) (by decide +kernel) (fun j {u φ} h k=>shell68 j (φ:=φ) h k) q
#print axioms order60
#print axioms order68
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
