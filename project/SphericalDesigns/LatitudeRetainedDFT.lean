import SphericalDesigns.LatitudeSamplingTruncation
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1500000
def canonical (k:ℤ):ℤ:=(k+512)%1024-512
def retained (J:ℕ):Finset ℤ:=Finset.Ico (-(J:ℤ)) (J:ℤ)
lemma canonical_fix {r:ℤ}(h:r∈retained 512):canonical r=r:=by unfold canonical; have hr:=Finset.mem_Ico.mp h;rw[Int.emod_eq_of_lt (by omega) (by omega)];omega
lemma canonical_remote {k r:ℤ}(same:canonical k=r)(ne:k≠r):511 < |k|:=by
  by_contra! small;have h:=abs_le.mp small;apply ne
  have m:k∈retained 512:=Finset.mem_Ico.mpr ⟨by omega,by omega⟩
  rw[←same,canonical_fix m]
lemma canonical_alias {k r:ℤ}(hr:r∈retained 512):canonical k=r ↔ (1024:ℤ)∣(k-r):=by
  have pr:=canonical_fix hr
  have ch:canonical k=canonical r ↔ (k+512) ≡ (r+512) [ZMOD 1024]:=by
    unfold canonical Int.ModEq;omega
  rw[pr] at ch
  rw[ch,Int.modEq_iff_dvd];constructor <;>rintro ⟨v,e⟩ <;>exact ⟨-v,by linarith only[e]⟩
theorem physical_row_alias (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)){r:ℤ}(hr:r∈retained 512):
  HasSum (fun k:ℤ=>if canonical k=r then actualCoefficient s n a k else 0) (dft s n a 1024 (-r)):=by
  have z:=actual_dft_alias s n a0 a1 dd 1024 (by decide) (-r)
  have u:=((Equiv.neg ℤ).hasSum_iff).mpr z
  apply u.congr_fun;intro k;change _=if (1024:ℤ)∣(-k- -r) then actualCoefficient s n a (- -k) else 0
  simp only[neg_neg,canonical_alias hr,show -k- -r=-(k-r) by ring,dvd_neg]
theorem alias_error_at_1024 (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)):
    (∑r∈retained 512,‖dft s n a 1024 (-r)-actualCoefficient s n a r‖)≤2*(Beta.Mhat (n+1):ℝ)/(11*511^11):=by
  have B:=physical_bounds s n a0 a1 dd
  have c:=physical_l1 s n a0 a1 dd
  have pos:0≤(Beta.Mhat (n+1):ℝ):=by simpa using (norm_nonneg _).trans ((B 1).2 (by decide))
  have er:=fold_error (c:=actualCoefficient s n a) (center:=canonical) (retained 512) 511 c.1 (fun r hr=>canonical_fix hr)
    (fun _ _ _ h ne=>canonical_remote h ne) (fun r=>dft s n a 1024 (-r)) (fun _ hr=>physical_row_alias s n a0 a1 dd hr)
  exact er.trans (far_sum c.1 511 (by decide) pos (fun k=>(B k).2)).2
lemma truncate_general {c apparent x:ℤ→ℂ}(P:Finset ℤ)(J:ℕ)(cut:∀k,k∉P→(J:ℤ) < |k|){B:ℝ}
    (g:∀k,‖x k‖≤B)(hs:Summable (fun k=>‖c k‖))(fs:Summable (far c J)):
  ‖(∑'k:ℤ,c k*x k)-∑k∈P,apparent k*x k‖ ≤
   ((∑'k:ℤ,far c J k)+∑k∈P,‖apparent k-c k‖)*B:=by
  have bp:0≤B:=(norm_nonneg _).trans (g 0)
  let A:=fun k:ℤ=>if k∈P then apparent k*x k else 0
  let ac:=fun k:ℤ=>if k∈P then ‖apparent k-c k‖ else 0
  have ha:HasSum A (∑k∈P,apparent k*x k):=by
    have tmp:=hasSum_sum_of_ne_finset_zero (L:=SummationFilter.unconditional ℤ) (s:=P) (f:=A) (fun k h=>by simp[A,h])
    convert tmp using 1;apply sum_congr rfl;intro k h;simp[A,h]
  have hc:HasSum ac (∑k∈P,‖apparent k-c k‖):=by
    have tmp:=hasSum_sum_of_ne_finset_zero (L:=SummationFilter.unconditional ℤ) (s:=P) (f:=ac) (fun k h=>by simp[ac,h])
    convert tmp using 1;apply sum_congr rfl;intro k h;simp[ac,h]
  have cc:Summable (fun k=>c k*x k):=Summable.of_norm_bounded (hs.mul_right B)
    (fun k=>by rw[norm_mul];exact mul_le_mul_of_nonneg_left (g k) (norm_nonneg _))
  have hle(k:ℤ):‖c k*x k-A k‖ ≤ (far c J k+ac k)*B:=by
    by_cases hk:k∈P
    · have far0:0≤far c J k:=by unfold far;split <;>positivity
      simp only[A,ac,if_pos hk,←sub_mul,norm_mul,norm_sub_rev (c k) (apparent k)]
      exact mul_le_mul (by linarith only[far0]) (g k) (norm_nonneg _) (by positivity)
    · simp only[A,ac,if_neg hk,sub_zero,add_zero,far,if_pos (cut _ hk),norm_mul];exact mul_le_mul_of_nonneg_left (g k) (norm_nonneg _)
  have major:HasSum (fun k=>(far c J k+ac k)*B) (((∑'k:ℤ,far c J k)+∑k∈P,‖apparent k-c k‖)*B):=(fs.hasSum.add hc).mul_right B
  have small:=Summable.of_nonneg_of_le (fun _=>norm_nonneg _) hle major.summable
  rw[←(cc.hasSum.sub ha).tsum_eq,←major.tsum_eq];exact (norm_tsum_le_tsum_norm small).trans (small.tsum_le_tsum hle major.summable)
/-- Actual 1024-point transform, cut to the 250 retained shifts. Valid for every
bounded input sequence, including wrapping the source index modulo the physical grid. -/
theorem actual_125_error (s:Bool)(n:ℕ){a B:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))
   (x:ℤ→ℂ)(hx:∀k,‖x k‖≤B):
   ‖(∑'k:ℤ,actualCoefficient s n a k*x k)-∑k∈retained 125,dft s n a 1024 (-k)*x k‖≤
   (2*(Beta.Mhat (n+1):ℝ)/(11*124^11)+2*(Beta.Mhat (n+1):ℝ)/(11*511^11))*B:=by
  have bp:0≤B:=(norm_nonneg _).trans (hx 0)
  have U:=physical_bounds s n a0 a1 dd
  have h:=physical_l1 s n a0 a1 dd
  have mp:0≤(Beta.Mhat (n+1):ℝ):=by simpa using (norm_nonneg _).trans ((U 1).2 (by decide))
  have farb:=far_sum h.1 124 (by decide) mp (fun k=>(U k).2)
  have incl:retained 125 ⊆ retained 512:=by intro k m;have:=mem_Ico.mp m;apply mem_Ico.mpr;constructor <;>omega
  have cut:∀k:ℤ,k∉retained 125→124 < |k|:=by intro k m;by_contra! z;have u:=abs_le.mp z;exact m (mem_Ico.mpr ⟨by omega,by omega⟩)
  apply (truncate_general (retained 125) 124 cut hx h.1 farb.1).trans
  apply mul_le_mul_of_nonneg_right _ bp
  exact add_le_add farb.2 ((sum_le_sum_of_subset_of_nonneg incl (fun _ _ _=>norm_nonneg _)).trans (alias_error_at_1024 s n a0 a1 dd))
end
end SphericalDesigns.Construction.Latitude.Kernel
