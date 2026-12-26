import SphericalDesigns.CloudExact
import SphericalDesigns.FixedPoint
import SphericalDesigns.Separation
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

/-- The single zonal real row is the actual zero-order complex observation;
its imaginary part is identically zero, not an independent constraint. -/
lemma zonalRead (t:ℕ) (d:Fin t) (p:Sphere2):
    ((scaledRows t p ⟨d,.inl ()⟩:ℝ):ℂ)=measuredMode 0 (d.val+1) p :=by
  have fm₀ : fm (pointDir p) (d.val+1) 0 true = ((rawWave 0 (d.val+1) (coordinate 2 p):ℝ):ℂ):=by
    have a:=test_eq_fm 0 (d.val+1) p
    rw[mode_xy] at a
    simpa using a.symm
  rw[measuredMode,mode_xy]
  change (↑(waveNorm 0 (d.val+1)*(fm (pointDir p) (d.val+1) 0 true).re/scaleEig (d.val+1)):ℂ)=_
  rw[fm₀]
  simp [modeScale,scaleEig]
  push_cast
  ring

/-- Actual full vanishing scaled feature vector, without choosing a basis of
test polynomials or assuming any latitude equations independently. -/
theorem exact_of_actual_zero {t n:ℕ} (hn:0<n) (p:Fin n→Sphere2)
   (h:(∑ j,scaledRows t (p j))=0) : ExactTo t p :=by
  apply exact_of_lat_and_motion hn p
  · intro k hk ht
    let d:Fin t:=⟨k-1,by omega⟩
    have e:d.val+1=k:=by dsimp[d];omega
    rw[←e,harmonicResidual]
    simp_rw[←zonalRead t d,←Complex.ofReal_sum]
    have sumzero:=congrArg (fun v:FullRows t=>v ⟨d,.inl ()⟩) h
    change (EuclideanSpace.projₗ (𝕜:=ℝ) (ι:=FullIdx t) _) (∑ j,scaledRows t (p j))=0 at sumzero
    rw[map_sum] at sumzero
    change (↑(∑ i, scaledRows t (p i) ⟨d,.inl ()⟩):ℂ)=0
    change (∑ i, scaledRows t (p i) ⟨d,.inl ()⟩)=0 at sumzero
    rw[sumzero];rfl
  · rw[h]
    ext i
    rcases i with ⟨_,⟨⟩|_⟩ <;> rfl

/-- Finite A/B/C gluing: from a rigorously bounded correction operator for the
actual scaled harmonic map and separation of the original finite node set to
a genuine, strictly distinct squared-cardinality t-design. No zero or final
unisolvence is assumed. -/
theorem finite_from_correction (t:ℕ) {E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] (nodes:E→Fin ((t+1)^2)→Sphere2)
    (J:E→L[ℝ]FullRows t) (R:FullRows t→L[ℝ]E) (ρ r:ℝ) (hρ:0≤ρ)
    (rightInv : ∀v,J (R v)=v)
    (hcont:Continuous (fun u=>∑ i,scaledRows t (nodes u i)))
    (bound:∀u, ‖u‖≤ρ → ‖R ((∑i,scaledRows t (nodes u i))-J u)‖≤ρ)
    (sep:∀i j,i≠j→2*r < dist (nodes 0 i) (nodes 0 j))
    (motion:∀u,‖u‖≤ρ→∀i,dist (nodes 0 i) (nodes u i)≤r): HasSquareDesign t :=by
  obtain ⟨u,hu,zero⟩:=exists_zero_on_ball J R _ rightInv ρ hρ hcont bound
  exact ⟨nodes u,injective_of_separated_motion _ _ _ sep (motion u hu),exact_of_actual_zero (by positivity) _ zero⟩
end
end SphericalDesigns.Polar
