import SphericalDesigns.PolarFFT954.J05F0
import SphericalDesigns.PolarFFT954.J05F1
import SphericalDesigns.PolarFFT954.J05F2
import SphericalDesigns.PolarFFT954.J05F3
import SphericalDesigns.PolarFFT954.J05T0
import SphericalDesigns.PolarFFT954.J05T1
import SphericalDesigns.PolarFFT954.J05T2
import SphericalDesigns.PolarFFT954.J05T3
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem branchF5:∀j:Fin 1024,Packed.check 5 zF05 zF06 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B5F0
 · exact B5F1
 · exact B5F2
 · exact B5F3
 · exact B5F4
 · exact B5F5
 · exact B5F6
 · exact B5F7
 · exact B5F8
 · exact B5F9
 · exact B5F10
 · exact B5F11
 · exact B5F12
 · exact B5F13
 · exact B5F14
 · exact B5F15
theorem branchT5:∀j:Fin 1024,Packed.check 5 zT05 zT06 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact B5T0
 · exact B5T1
 · exact B5T2
 · exact B5T3
 · exact B5T4
 · exact B5T5
 · exact B5T6
 · exact B5T7
 · exact B5T8
 · exact B5T9
 · exact B5T10
 · exact B5T11
 · exact B5T12
 · exact B5T13
 · exact B5T14
 · exact B5T15

end SphericalDesigns.Construction.BoxFFT.Polar954FFT
