import SphericalDesigns.PolarFFT954.J03F0
import SphericalDesigns.PolarFFT954.J03F1
import SphericalDesigns.PolarFFT954.J03F2
import SphericalDesigns.PolarFFT954.J03F3
import SphericalDesigns.PolarFFT954.J03T0
import SphericalDesigns.PolarFFT954.J03T1
import SphericalDesigns.PolarFFT954.J03T2
import SphericalDesigns.PolarFFT954.J03T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF3:∀j:Fin 1024,Packed.check 3 zF03 zF04 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B3F0
 · exact B3F1
 · exact B3F2
 · exact B3F3
 · exact B3F4
 · exact B3F5
 · exact B3F6
 · exact B3F7
 · exact B3F8
 · exact B3F9
 · exact B3F10
 · exact B3F11
 · exact B3F12
 · exact B3F13
 · exact B3F14
 · exact B3F15
theorem branchT3:∀j:Fin 1024,Packed.check 3 zT03 zT04 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B3T0
 · exact B3T1
 · exact B3T2
 · exact B3T3
 · exact B3T4
 · exact B3T5
 · exact B3T6
 · exact B3T7
 · exact B3T8
 · exact B3T9
 · exact B3T10
 · exact B3T11
 · exact B3T12
 · exact B3T13
 · exact B3T14
 · exact B3T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
