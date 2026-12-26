import SphericalDesigns.Source954.J00
import SphericalDesigns.Source954.J01
import SphericalDesigns.Source954.J02
import SphericalDesigns.Source954.J03
import SphericalDesigns.Source954.J04
import SphericalDesigns.Source954.J05
import SphericalDesigns.Source954.J06
import SphericalDesigns.Source954.J07
import SphericalDesigns.Source954.J08
import SphericalDesigns.Source954.J09
namespace SphericalDesigns.Construction.BoxFFT.Mass954
def layers(s:Bool)(n:ℕ):Array ℕ:=match n with
| 0=>if s then rawT else rawF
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
theorem all_butterflies(s:Bool){n:ℕ}(h:n<10):∀j:Fin 1024,Packed.check n (layers s n) (layers s (n+1)) j.val=true:=by
 interval_cases n
 · cases s;exact butterfly_F00;exact butterfly_T00
 · cases s;exact butterfly_F01;exact butterfly_T01
 · cases s;exact butterfly_F02;exact butterfly_T02
 · cases s;exact butterfly_F03;exact butterfly_T03
 · cases s;exact butterfly_F04;exact butterfly_T04
 · cases s;exact butterfly_F05;exact butterfly_T05
 · cases s;exact butterfly_F06;exact butterfly_T06
 · cases s;exact butterfly_F07;exact butterfly_T07
 · cases s;exact butterfly_F08;exact butterfly_T08
 · cases s;exact butterfly_F09;exact butterfly_T09

end SphericalDesigns.Construction.BoxFFT.Mass954
