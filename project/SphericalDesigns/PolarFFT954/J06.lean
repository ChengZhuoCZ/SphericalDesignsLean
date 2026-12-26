import SphericalDesigns.PolarFFT954.J06F0
import SphericalDesigns.PolarFFT954.J06F1
import SphericalDesigns.PolarFFT954.J06F2
import SphericalDesigns.PolarFFT954.J06F3
import SphericalDesigns.PolarFFT954.J06T0
import SphericalDesigns.PolarFFT954.J06T1
import SphericalDesigns.PolarFFT954.J06T2
import SphericalDesigns.PolarFFT954.J06T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF6:∀j:Fin 1024,Packed.check 6 zF06 zF07 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B6F0
 · exact B6F1
 · exact B6F2
 · exact B6F3
 · exact B6F4
 · exact B6F5
 · exact B6F6
 · exact B6F7
 · exact B6F8
 · exact B6F9
 · exact B6F10
 · exact B6F11
 · exact B6F12
 · exact B6F13
 · exact B6F14
 · exact B6F15
theorem branchT6:∀j:Fin 1024,Packed.check 6 zT06 zT07 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B6T0
 · exact B6T1
 · exact B6T2
 · exact B6T3
 · exact B6T4
 · exact B6T5
 · exact B6T6
 · exact B6T7
 · exact B6T8
 · exact B6T9
 · exact B6T10
 · exact B6T11
 · exact B6T12
 · exact B6T13
 · exact B6T14
 · exact B6T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
