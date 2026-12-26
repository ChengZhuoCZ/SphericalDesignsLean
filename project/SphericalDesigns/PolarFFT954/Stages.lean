import SphericalDesigns.PolarFFT954.J00
import SphericalDesigns.PolarFFT954.J01
import SphericalDesigns.PolarFFT954.J02
import SphericalDesigns.PolarFFT954.J03
import SphericalDesigns.PolarFFT954.J04
import SphericalDesigns.PolarFFT954.J05
import SphericalDesigns.PolarFFT954.J06
import SphericalDesigns.PolarFFT954.J07
import SphericalDesigns.PolarFFT954.J08
import SphericalDesigns.PolarFFT954.J09
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
def layers(s:Bool):ℕ→Array ℕ
| 0=>if s then packedT else packedF
| 1=>if s then zT01 else zF01
| 2=>if s then zT02 else zF02
| 3=>if s then zT03 else zF03
| 4=>if s then zT04 else zF04
| 5=>if s then zT05 else zF05
| 6=>if s then zT06 else zF06
| 7=>if s then zT07 else zF07
| 8=>if s then zT08 else zF08
| 9=>if s then zT09 else zF09
| 10=>if s then zT10 else zF10
| _=>#[]
theorem passed (s:Bool)(n:ℕ)(hn:n<10)(j:Fin 1024):Packed.check n (layers s n) (layers s (n+1)) j.val=true:=by
 interval_cases n <;> cases s
 · exact branchF0 j
 · exact branchT0 j
 · exact branchF1 j
 · exact branchT1 j
 · exact branchF2 j
 · exact branchT2 j
 · exact branchF3 j
 · exact branchT3 j
 · exact branchF4 j
 · exact branchT4 j
 · exact branchF5 j
 · exact branchT5 j
 · exact branchF6 j
 · exact branchT6 j
 · exact branchF7 j
 · exact branchT7 j
 · exact branchF8 j
 · exact branchT8 j
 · exact branchF9 j
 · exact branchT9 j
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
