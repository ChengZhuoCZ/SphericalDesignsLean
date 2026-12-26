import SphericalDesigns.PolarFFT954.J02F0
import SphericalDesigns.PolarFFT954.J02F1
import SphericalDesigns.PolarFFT954.J02F2
import SphericalDesigns.PolarFFT954.J02F3
import SphericalDesigns.PolarFFT954.J02T0
import SphericalDesigns.PolarFFT954.J02T1
import SphericalDesigns.PolarFFT954.J02T2
import SphericalDesigns.PolarFFT954.J02T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF2:∀j:Fin 1024,Packed.check 2 zF02 zF03 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B2F0
 · exact B2F1
 · exact B2F2
 · exact B2F3
 · exact B2F4
 · exact B2F5
 · exact B2F6
 · exact B2F7
 · exact B2F8
 · exact B2F9
 · exact B2F10
 · exact B2F11
 · exact B2F12
 · exact B2F13
 · exact B2F14
 · exact B2F15
theorem branchT2:∀j:Fin 1024,Packed.check 2 zT02 zT03 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B2T0
 · exact B2T1
 · exact B2T2
 · exact B2T3
 · exact B2T4
 · exact B2T5
 · exact B2T6
 · exact B2T7
 · exact B2T8
 · exact B2T9
 · exact B2T10
 · exact B2T11
 · exact B2T12
 · exact B2T13
 · exact B2T14
 · exact B2T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
