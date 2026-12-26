import SphericalDesigns.LatitudeOperatorPhysical
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Real Complex Set Finset
noncomputable section
set_option maxHeartbeats 1400000
/-- G(x)=sum physCoeff(G,l) exp(+2πilx). Numerical FFT uses this sign. -/
def physCoeff (f:ℝ→ℂ)(k:ℤ):ℂ:=coeff f (-k)
theorem endpoint_convention : (-125:ℤ)∈retained 125 ∧ (125:ℤ)∉retained 125 ∧
    canonical (-125+1024) = -125 ∧ canonical (125-1024)=125 :=by decide
theorem standard_fourier (f:ℝ→ℂ)(hf:Continuous f)(k:ℤ):fourierCoeff (period f hf) k=physCoeff f k:=fourier f hf k
/-- The sign reversal takes place *before* the cutoff. In particular the retained
endpoint is −J and not +J; this matters in the finite Hankel endpoint block. -/
theorem standard_cutoff {f:ℝ→ℂ}(hf:Continuous f){M B:ℝ}(decay:∀l:ℤ,l≠0→‖coeff f l‖≤M/|(l:ℝ)|^12)
   (x:ℤ→ℂ)(hx:∀k,‖x k‖≤B):
   ‖(∑'k:ℤ,physCoeff f k*x k)-∑k∈retained 125,sample f hf 1024 k*x k‖≤
   (2*M/(11*124^11)+2*M/(11*511^11))*B:=by
  have p:0≤M:=by simpa using (norm_nonneg _).trans (decay 1 (by decide))
  have bp:0≤B:=(norm_nonneg _).trans (hx 0)
  have ndec(k:ℤ)(nk:k≠0):‖physCoeff f k‖≤M/|(k:ℝ)|^12:=by
    simpa only[physCoeff,Int.cast_neg,abs_neg] using decay (-k) (neg_ne_zero.mpr nk)
  have h:=absolute ndec
  have fold:=fold_error (c:=physCoeff f) (center:=canonical) (retained 512) 511 h (fun r hr=>canonical_fix hr)
    (fun _ _ _ hr ne=>canonical_remote hr ne) (fun r=>sample f hf 1024 r) (fun r hr=>by
      have z:=exact_alias hf (absolute decay) 1024 (by decide) r
      apply z.congr_fun;intro k;simp only[physCoeff,canonical_alias hr];rfl)
  have fa:=far_sum h 124 (by decide) p ndec
  have aliasb:=fold.trans (far_sum h 511 (by decide) p ndec).2
  have incl:retained 125 ⊆ retained 512:=by intro k m;have:=Finset.mem_Ico.mp m;apply Finset.mem_Ico.mpr;constructor <;>omega
  have cut:∀k:ℤ,k∉retained 125→124 < |k|:=by intro k m;by_contra! z;have u:=abs_le.mp z;exact m (Finset.mem_Ico.mpr ⟨by omega,by omega⟩)
  exact (truncate_general (retained 125) 124 cut hx h fa.1).trans
    (mul_le_mul_of_nonneg_right (add_le_add fa.2 ((sum_le_sum_of_subset_of_nonneg incl (fun _ _ _=>norm_nonneg _)).trans aliasb)) bp)
def ManuscriptAccurate (f:ℝ→ℂ)(M:ℝ):Prop:=
  ∃hf:Continuous f,∀(x:ℤ→ℂ)(B:ℝ), (∀k,‖x k‖≤B) →
    ‖(∑'k:ℤ,physCoeff f k*x k)-∑k∈retained 125,sample f hf 1024 k*x k‖≤
    (2*M/(11*124^11)+2*M/(11*511^11))*B
theorem certify {f:Jets}(hf:chain f){A d:ℝ}(pa:0≤A)(pd:0≤d)
   (bounds:∀{x:ℝ}, -(1/20)≤x→x≤1+1/20→∀j:ℕ,‖f j x‖≤A*d^j):ManuscriptAccurate (f 0) (tailM A d):=by
  refine ⟨cont_jet hf 0,fun x B hx=> standard_cutoff _ (fun l nz=>?_) x hx⟩
  rw[glued_coeff hf];exact (general_decay hf pa pd bounds nz).trans_eq (by unfold tailM;rw[mul_pow];ring)
theorem mass_standard (s:Bool){a h:ℝ}(ap:0<a)(a1:a≤106/100)(hp:0≤h)(hu:h≤6)(dd:1/2<Real.sin (a/2)):
   ManuscriptAccurate (fun u=>component s (pairAt a u (massSource a h))) (tailM 24 (15/2)):=by
  rw[←funext (mass_ident s ap h)];exact certify (mass_chain s a h) (by norm_num) (by norm_num) (fun _ _ k=>mass_bound s ap.le a1 hp hu dd k _)
theorem exterior_standard (r c:Bool){a:ℝ}(ap:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)):
   ManuscriptAccurate (exteriorActual r c a) (tailM 8 5):=by
  rw[←funext (fun u=>exterior_ident r c a u (by linarith))];exact certify (exterior_chain r c a) (by norm_num) (by norm_num) (fun _ _ k=>exterior_bound r c ap a1 dd k _)
theorem nonlinear_standard (s:Bool)(n:ℕ){a:ℝ}(ap:0≤a)(au:a≤106/100)(dd:1/2<Real.sin (a/2)):
   ManuscriptAccurate (fun u=>component s (pairAt a u (source n))) (Beta.Mhat (n+1):ℝ):=by
  rw[←funext (base_ident s n a)];refine ⟨cont_jet (at_chain s n a) 0,fun x B hx=>standard_cutoff _ (fun l nz=>?_) x hx⟩
  rw[glued_coeff (at_chain s n a),←source_piece_coefficient];exact ((physical_bounds s n ap au dd l).2 nz)
theorem standard_all (i:Fin 50):
    (∀s:Bool, ManuscriptAccurate (fun u=>component s (pairAt (realRatio i) u (massSource (realRatio i) (Transition.Geom.spacing i)))) (tailM 24 (15/2))) ∧
    (∀r c:Bool, ManuscriptAccurate (exteriorActual r c (realRatio i)) (tailM 8 5)) ∧
    (∀(s:Bool)(n:ℕ), ManuscriptAccurate (fun u=>component s (pairAt (realRatio i) u (source n))) (Beta.Mhat (n+1):ℝ)):=by
  obtain ⟨ap,au,dd,_,hp,hu⟩:=true_parameters i
  exact ⟨fun s=>mass_standard s ap au hp hu dd,fun r c=>exterior_standard r c ap.le au dd,fun s n=>nonlinear_standard s n ap.le au dd⟩
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
