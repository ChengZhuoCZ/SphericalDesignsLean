import SphericalDesigns.Box954.ActualTangents
import SphericalDesigns.Box954.AmbientFeatures
import SphericalDesigns.MeasuredColumns
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
def toMode (t:ℕ)(d:Fin t)(m:Fin (d.val+1)):FullRows t→L[ℝ]ℂ:=
  Complex.ofRealCLM.comp (EuclideanSpace.proj (𝕜:=ℝ) ⟨d,.inr ⟨m,false⟩⟩)+
    Complex.I • Complex.ofRealCLM.comp (EuclideanSpace.proj (𝕜:=ℝ) ⟨d,.inr ⟨m,true⟩⟩)
lemma mode_reads(t:ℕ)(d:Fin t)(m:Fin (d.val+1))(p:Sphere2):
 toMode t d m (ambientRows t p.val)=measuredMode (m.val+1) (d.val+1-(m.val+1)) p:=by
 rw[same_rows];exact complexRead t d m p
lemma south_deriv(θ φ:ℝ):
 HasDerivAt (fun x=>(latlon x φ).val) (south θ φ) θ:=by
 have e(i:Fin 3):HasDerivAt (fun x=>(latlon x φ).val i) (south θ φ i) θ:=by
  fin_cases i
  · exact (Real.hasDerivAt_sin θ).mul_const (cos φ)
  · exact (Real.hasDerivAt_sin θ).mul_const (sin φ)
  · exact Real.hasDerivAt_cos θ
 exact euclid_deriv e
lemma east_deriv(θ φ:ℝ):
 HasDerivAt (fun x=>(latlon θ x).val) (sin θ • east φ) φ:=by
 have e(i:Fin 3):HasDerivAt (fun x=>(latlon θ x).val i) ((sin θ • east φ) i) φ:=by
  fin_cases i
  · exact (Real.hasDerivAt_cos φ).const_mul (sin θ)
  · exact (Real.hasDerivAt_sin φ).const_mul (sin θ)
  · simpa [east] using (hasDerivAt_const φ (cos θ))
 exact euclid_deriv e
theorem true_north_read (t:ℕ)(d:Fin t)(m:Fin (d.val+1))(θ φ:ℝ):
 let a:=m.val+1;let b:=d.val+1-a
 toMode t d m (trueLinear t (latlon θ φ) (south θ φ))=
   ((realModeNorm a*northCol a b θ:ℝ):ℂ)*phase a φ:=by
 dsimp only;let a:=m.val+1;let b:=d.val+1-a
 have slope:=((smooth_rows t).differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt θ (south_deriv θ φ)
 have v:HasDerivAt (fun x=>toMode t d m (ambientRows t (latlon x φ).val)) _ θ:=
   (toMode t d m).hasFDerivAt.comp_hasDerivAt θ slope
 have eq:(fun x=>toMode t d m (ambientRows t (latlon x φ).val))=(fun x=>measuredMode a b (latlon x φ)):=funext (fun _=>mode_reads ..)
 rw[eq] at v
 exact v.unique (measured_north a b θ φ)
theorem true_east_read(t:ℕ)(d:Fin t)(m:Fin (d.val+1))(θ φ:ℝ)(nz:sin θ≠0):
 let a:=m.val+1;let b:=d.val+1-a
 toMode t d m (trueLinear t (latlon θ φ) (east φ))=
   ((realModeNorm a*eastCol a b θ:ℝ):ℂ)*Complex.I*phase a φ:=by
 dsimp only;let a:=m.val+1;let b:=d.val+1-a
 have slope:=((smooth_rows t).differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt φ (east_deriv θ φ)
 have v:HasDerivAt (fun x=>toMode t d m (ambientRows t (latlon θ x).val)) _ φ:=
   (toMode t d m).hasFDerivAt.comp_hasDerivAt φ slope
 have eq:(fun x=>toMode t d m (ambientRows t (latlon θ x).val))=(fun x=>measuredMode a b (latlon θ x)):=funext (fun _=>mode_reads ..)
 rw[eq] at v
 have e:=measured_east a b θ φ
 rw[v.deriv] at e
 change toMode t d m (trueLinear t (latlon θ φ) (sin θ • east φ))/(sin θ:ℂ)=_ at e
 rw[map_smul,map_smul,Complex.real_smul] at e
 have nz':(sin θ:ℂ)≠0:=Complex.ofReal_ne_zero.mpr nz
 rw[mul_div_cancel_left₀ _ nz'] at e
 exact e
#print axioms true_north_read
#print axioms true_east_read
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
