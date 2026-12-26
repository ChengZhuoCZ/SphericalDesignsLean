import SphericalDesigns.PolarFFT954.J09F0
import SphericalDesigns.PolarFFT954.J09F1
import SphericalDesigns.PolarFFT954.J09F2
import SphericalDesigns.PolarFFT954.J09F3
import SphericalDesigns.PolarFFT954.J09T0
import SphericalDesigns.PolarFFT954.J09T1
import SphericalDesigns.PolarFFT954.J09T2
import SphericalDesigns.PolarFFT954.J09T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF9:∀j:Fin 1024,Packed.check 9 zF09 zF10 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B9F0
 · exact B9F1
 · exact B9F2
 · exact B9F3
 · exact B9F4
 · exact B9F5
 · exact B9F6
 · exact B9F7
 · exact B9F8
 · exact B9F9
 · exact B9F10
 · exact B9F11
 · exact B9F12
 · exact B9F13
 · exact B9F14
 · exact B9F15
theorem branchT9:∀j:Fin 1024,Packed.check 9 zT09 zT10 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B9T0
 · exact B9T1
 · exact B9T2
 · exact B9T3
 · exact B9T4
 · exact B9T5
 · exact B9T6
 · exact B9T7
 · exact B9T8
 · exact B9T9
 · exact B9T10
 · exact B9T11
 · exact B9T12
 · exact B9T13
 · exact B9T14
 · exact B9T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
