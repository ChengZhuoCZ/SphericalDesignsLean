import SphericalDesigns.PolarFFT954.J08F0
import SphericalDesigns.PolarFFT954.J08F1
import SphericalDesigns.PolarFFT954.J08F2
import SphericalDesigns.PolarFFT954.J08F3
import SphericalDesigns.PolarFFT954.J08T0
import SphericalDesigns.PolarFFT954.J08T1
import SphericalDesigns.PolarFFT954.J08T2
import SphericalDesigns.PolarFFT954.J08T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF8:∀j:Fin 1024,Packed.check 8 zF08 zF09 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B8F0
 · exact B8F1
 · exact B8F2
 · exact B8F3
 · exact B8F4
 · exact B8F5
 · exact B8F6
 · exact B8F7
 · exact B8F8
 · exact B8F9
 · exact B8F10
 · exact B8F11
 · exact B8F12
 · exact B8F13
 · exact B8F14
 · exact B8F15
theorem branchT8:∀j:Fin 1024,Packed.check 8 zT08 zT09 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B8T0
 · exact B8T1
 · exact B8T2
 · exact B8T3
 · exact B8T4
 · exact B8T5
 · exact B8T6
 · exact B8T7
 · exact B8T8
 · exact B8T9
 · exact B8T10
 · exact B8T11
 · exact B8T12
 · exact B8T13
 · exact B8T14
 · exact B8T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
