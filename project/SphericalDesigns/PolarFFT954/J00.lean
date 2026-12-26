import SphericalDesigns.PolarFFT954.J00F0
import SphericalDesigns.PolarFFT954.J00F1
import SphericalDesigns.PolarFFT954.J00F2
import SphericalDesigns.PolarFFT954.J00F3
import SphericalDesigns.PolarFFT954.J00T0
import SphericalDesigns.PolarFFT954.J00T1
import SphericalDesigns.PolarFFT954.J00T2
import SphericalDesigns.PolarFFT954.J00T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF0:∀j:Fin 1024,Packed.check 0 packedF zF01 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B0F0
 · exact B0F1
 · exact B0F2
 · exact B0F3
 · exact B0F4
 · exact B0F5
 · exact B0F6
 · exact B0F7
 · exact B0F8
 · exact B0F9
 · exact B0F10
 · exact B0F11
 · exact B0F12
 · exact B0F13
 · exact B0F14
 · exact B0F15
theorem branchT0:∀j:Fin 1024,Packed.check 0 packedT zT01 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B0T0
 · exact B0T1
 · exact B0T2
 · exact B0T3
 · exact B0T4
 · exact B0T5
 · exact B0T6
 · exact B0T7
 · exact B0T8
 · exact B0T9
 · exact B0T10
 · exact B0T11
 · exact B0T12
 · exact B0T13
 · exact B0T14
 · exact B0T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
