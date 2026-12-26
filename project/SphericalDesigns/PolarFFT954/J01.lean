import SphericalDesigns.PolarFFT954.J01F0
import SphericalDesigns.PolarFFT954.J01F1
import SphericalDesigns.PolarFFT954.J01F2
import SphericalDesigns.PolarFFT954.J01F3
import SphericalDesigns.PolarFFT954.J01T0
import SphericalDesigns.PolarFFT954.J01T1
import SphericalDesigns.PolarFFT954.J01T2
import SphericalDesigns.PolarFFT954.J01T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF1:∀j:Fin 1024,Packed.check 1 zF01 zF02 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B1F0
 · exact B1F1
 · exact B1F2
 · exact B1F3
 · exact B1F4
 · exact B1F5
 · exact B1F6
 · exact B1F7
 · exact B1F8
 · exact B1F9
 · exact B1F10
 · exact B1F11
 · exact B1F12
 · exact B1F13
 · exact B1F14
 · exact B1F15
theorem branchT1:∀j:Fin 1024,Packed.check 1 zT01 zT02 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B1T0
 · exact B1T1
 · exact B1T2
 · exact B1T3
 · exact B1T4
 · exact B1T5
 · exact B1T6
 · exact B1T7
 · exact B1T8
 · exact B1T9
 · exact B1T10
 · exact B1T11
 · exact B1T12
 · exact B1T13
 · exact B1T14
 · exact B1T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
