import SphericalDesigns.LatitudeManuscriptSign
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1800000
theorem sample_mod {f:ℝ→ℂ}(hf:Continuous f)(ha:Summable (fun k=>‖coeff f k‖))
    {k h:ℤ}(he:(1024:ℤ)∣k-h):sample f hf 1024 k=sample f hf 1024 h:=by
  apply (exact_alias hf ha 1024 (by decide) k).unique
  apply (exact_alias hf ha 1024 (by decide) h).congr_fun;intro l
  have v:((1024:ℤ)∣l-k)↔((1024:ℤ)∣l-h):=by
    constructor
    · intro a;simpa only[sub_add_sub_cancel] using dvd_add a he
    · intro a;convert dvd_sub a he using 1 <;>ring
  change (if (1024:ℤ)∣l-k then _ else _)=(if (1024:ℤ)∣l-h then _ else _)
  simp only[v]
/-- All aliases of the retained edge −125 and of the unretained +125 have
absolute wave number ≥899; no symmetry of the actual symbol is assumed. -/
theorem single_alias {f:ℝ→ℂ}(hf:Continuous f){M:ℝ}
    (decay:∀l:ℤ,l≠0→‖coeff f l‖≤M/|(l:ℝ)|^12) (r:ℤ)(hr:|r|≤125):
    ‖sample f hf 1024 r-physCoeff f r‖≤2*M/(11*898^11):=by
  have p:0≤M:=by simpa using (norm_nonneg _).trans (decay 1 (by decide))
  have nd(k:ℤ)(nk:k≠0):‖physCoeff f k‖≤M/|(k:ℝ)|^12:=by
    simpa only[physCoeff,Int.cast_neg,abs_neg] using decay (-k) (neg_ne_zero.mpr nk)
  have c:=absolute nd
  have hr0:=abs_le.mp hr
  have rP:r∈retained 512:=Finset.mem_Ico.mpr ⟨by omega,by omega⟩
  have fold:=fold_error (c:=physCoeff f) (center:=canonical) {r} 898 c
    (fun s hs=>by simpa only[Finset.mem_singleton.mp hs] using canonical_fix rP)
    (fun s hs k v n=>by
      rw[mem_singleton] at hs;subst s
      obtain ⟨b,hb⟩:=(canonical_alias rP).mp v
      have z:b≠0:=by intro eq;subst b;simp at hb;omega
      have t:=le_abs_self k;have u:=neg_le_abs k;omega)
    (fun s=>sample f hf 1024 s) (fun s hs=>by
      rw[mem_singleton] at hs;subst s
      apply (exact_alias hf (absolute decay) 1024 (by decide) r).congr_fun
      intro k;simp only[canonical_alias rP,physCoeff];rfl)
  simpa only[Finset.sum_singleton,Nat.cast_ofNat] using fold.trans (far_sum c 898 (by decide) p nd).2
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
