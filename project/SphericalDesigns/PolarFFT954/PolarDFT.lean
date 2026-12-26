import SphericalDesigns.PolarFFT954.Lookup
import SphericalDesigns.PolarFFT954.CheckInputs
import SphericalDesigns.PolarFFT954.Stages
import SphericalDesigns.PolarFFTStack
import SphericalDesigns.LatitudeFFTPrecision
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
open Real Complex Latitude.Kernel
open Latitude.Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 900000
def G(s:Bool)(j:ℕ):ℂ:=(1/64:ℂ)*Operator.blendF (C954.unblended s) (centered j)
theorem initial(s:Bool)(j:ℕ)(hj:j<1024):Holds B (Packed.cell (layers s 0) 0 j) (G s j):=by
 have b:=C954.blend_bound s tab table_true j hj
 have w:=realScale_ok (rq_sound (1/64:ℚ)) b
 have z:Holds B (inlet s j) (G s j):=by simpa only[inlet,G,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat,Complex.ofReal_div,Complex.ofReal_one,Complex.ofReal_ofNat] using w
 have h:=of_decide_eq_true (everyInput j hj)
 cases s
 · exact widen h.1 z
 · exact widen h.2 z
theorem polar_DFT(s:Bool)(k:Fin 1024):
 ‖(1024:ℂ)⁻¹*eval 10 (G s) k.val-Packed.approx (layers s 10) k.val‖<186/10^12:=
 Packed.normalized_error _ _ _ (Packed.apply_raw_stack (G s) (layers s) (initial s) (passed s) k)
#print axioms polar_DFT
end
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
