import SphericalDesigns.PolarFFT954.J04F0
import SphericalDesigns.PolarFFT954.J04F1
import SphericalDesigns.PolarFFT954.J04F2
import SphericalDesigns.PolarFFT954.J04F3
import SphericalDesigns.PolarFFT954.J04T0
import SphericalDesigns.PolarFFT954.J04T1
import SphericalDesigns.PolarFFT954.J04T2
import SphericalDesigns.PolarFFT954.J04T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF4:∀j:Fin 1024,Packed.check 4 zF04 zF05 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B4F0
 · exact B4F1
 · exact B4F2
 · exact B4F3
 · exact B4F4
 · exact B4F5
 · exact B4F6
 · exact B4F7
 · exact B4F8
 · exact B4F9
 · exact B4F10
 · exact B4F11
 · exact B4F12
 · exact B4F13
 · exact B4F14
 · exact B4F15
theorem branchT4:∀j:Fin 1024,Packed.check 4 zT04 zT05 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B4T0
 · exact B4T1
 · exact B4T2
 · exact B4T3
 · exact B4T4
 · exact B4T5
 · exact B4T6
 · exact B4T7
 · exact B4T8
 · exact B4T9
 · exact B4T10
 · exact B4T11
 · exact B4T12
 · exact B4T13
 · exact B4T14
 · exact B4T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
