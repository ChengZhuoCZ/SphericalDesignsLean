import SphericalDesigns.PolarFFT954.TrueSymbol
import SphericalDesigns.LatitudePulseSeries
import SphericalDesigns.Box954.NonlinearCosineAction
import SphericalDesigns.SourceSolve954.DefectDefs
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Set Operator BoxFFT PolarSinc
noncomputable section
set_option maxHeartbeats 650000
lemma canonical_band{k:ℤ}(band:-953≤k∧k≤953):
 let x:ℝ:=(center954 k:ℝ)/1009
 let u:ℝ:=(k:ℝ)/954
 x∈Icc (-(1/2):ℝ) (1/2) ∧ α954*(x+(coset954 k:ℝ))=u ∧ |u|≤1:=by
 dsimp only
 obtain ⟨a,b,t⟩:=centered954 band
 have A:(-504:ℝ)≤(center954 k:ℝ):=by exact_mod_cast a
 have B:(center954 k:ℝ)≤504:=by exact_mod_cast b
 have T:(k:ℝ)=(center954 k:ℝ)+1009*(coset954 k:ℝ):=by exact_mod_cast t
 have K:(-953:ℝ)≤(k:ℝ):=by exact_mod_cast band.1
 have K':(k:ℝ)≤953:=by exact_mod_cast band.2
 refine ⟨⟨by linarith,by linarith⟩,?_,abs_le.mpr ⟨by linarith,by linarith⟩⟩
 unfold α954;linarith
lemma read_source(c:ℤ→ℂ)(b:ℤ)(ac:Summable (fun k=>‖c k‖)){v:ℂ}
 (h:HasSum (fun k:ℤ=>c k*phase k ((b:ℝ)/1009)) v):
 read954 b (fun z=>sourcePeriod c 1009 z.val)=v:=by
 have s:=read_period c (chi954 b) ac
 exact s.unique (h.congr_fun (fun k=>by rw[chi_int];ring))
lemma pulse_read(s:Bool){b:ℤ}(xx:(b:ℝ)/1009∈Icc (-(1/2):ℝ) (1/2)):
 read954 b (fun z=>sourcePeriod (taggedPulse s) 1009 z.val)=Pulse.compactPulse (!s) (realRatio 4) ((b:ℝ)/1009):=by
 apply read_source _ _ (Pulse.anchor_l1 (!s) 4)
 exact Pulse.compact_series (!s) 4 xx
lemma defect_read(s:Bool){b:ℤ}(xx:(b:ℝ)/1009∈Icc (-(1/2):ℝ) (1/2)):
 read954 b (fun z=>sourcePeriod (defectCoeff s) 1009 z.val)=blendF (Polar954FFT.f s) ((b:ℝ)/1009):=by
 have lo:950≤(954:ℝ):=by norm_num
 have ⟨a,h,g,up,sa⟩:=alpha954params
 have ac:Summable (fun k=>‖defectCoeff s k‖):=
  absolute (M:=polarCap) (fun _ nk=>genuine_symbol_decay s lo h g a.le up sa nk)
 apply read_source _ _ ac
 apply symbol_series _ _ ac xx
 exact (clipped_smooth (f:=tPair s) (fun _ l h'=>real_pair_analytic s lo h g a.le up l h')).continuous
theorem actual_polar_source{k:ℤ}(band:-953≤k∧k≤953):
 let u:ℝ:=(k:ℝ)/954
 let b:=center954 k
 linFrequency (1/2) u (read954 b (fun z=>sourcePeriod (defectCoeff true) 1009 z.val))
   (read954 b (fun z=>sourcePeriod (defectCoeff false) 1009 z.val))=
 smoothG 954 H954 α954 ((k:ℂ)/1009):=by
 obtain ⟨xj,e,hu⟩:=canonical_band band
 dsimp only at xj e hu ⊢
 rw[defect_read true xj,defect_read false xj,←e]
 have z:=polar_mode xj (coset954 k) (by simpa only[e] using hu)
 rw[z,e,polarRequest]
 rw[show ((k:ℝ)/954)/α954=(k:ℝ)/1009 by unfold α954;ring]
 push_cast;rfl
theorem actual_anchor_null{k:ℤ}(band:-953≤k∧k≤953):
 let u:ℝ:=(k:ℝ)/954
 let b:=center954 k
 linFrequency (1/2) u (read954 b (fun z=>sourcePeriod (taggedPulse true) 1009 z.val))
   (read954 b (fun z=>sourcePeriod (taggedPulse false) 1009 z.val))=0:=by
 obtain ⟨xj,e,hu⟩:=canonical_band band
 dsimp only at xj e hu ⊢
 rw[pulse_read true xj,pulse_read false xj,←e]
 exact Pulse.true_null (by norm_num[α954]:1<α954*(1-1/20)) _ (e ▸ hu)
#print axioms actual_polar_source
#print axioms actual_anchor_null
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
