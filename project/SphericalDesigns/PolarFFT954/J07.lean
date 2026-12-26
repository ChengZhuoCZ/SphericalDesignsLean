import SphericalDesigns.PolarFFT954.J07F0
import SphericalDesigns.PolarFFT954.J07F1
import SphericalDesigns.PolarFFT954.J07F2
import SphericalDesigns.PolarFFT954.J07F3
import SphericalDesigns.PolarFFT954.J07T0
import SphericalDesigns.PolarFFT954.J07T1
import SphericalDesigns.PolarFFT954.J07T2
import SphericalDesigns.PolarFFT954.J07T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF7:∀j:Fin 1024,Packed.check 7 zF07 zF08 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B7F0
 · exact B7F1
 · exact B7F2
 · exact B7F3
 · exact B7F4
 · exact B7F5
 · exact B7F6
 · exact B7F7
 · exact B7F8
 · exact B7F9
 · exact B7F10
 · exact B7F11
 · exact B7F12
 · exact B7F13
 · exact B7F14
 · exact B7F15
theorem branchT7:∀j:Fin 1024,Packed.check 7 zT07 zT08 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B7T0
 · exact B7T1
 · exact B7T2
 · exact B7T3
 · exact B7T4
 · exact B7T5
 · exact B7T6
 · exact B7T7
 · exact B7T8
 · exact B7T9
 · exact B7T10
 · exact B7T11
 · exact B7T12
 · exact B7T13
 · exact B7T14
 · exact B7T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
