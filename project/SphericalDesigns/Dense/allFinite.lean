import SphericalDesigns.Dense.Range
import SphericalDesigns.Dense.U200
import SphericalDesigns.Dense.U300
import SphericalDesigns.Dense.U375
import SphericalDesigns.Dense.U425
import SphericalDesigns.Dense.U475
import SphericalDesigns.Dense.U550
import SphericalDesigns.Dense.U601
import SphericalDesigns.Dense.U655
import SphericalDesigns.Dense.U710
import SphericalDesigns.Dense.U755
import SphericalDesigns.Dense.U804
import SphericalDesigns.Dense.U845
import SphericalDesigns.Dense.U880
import SphericalDesigns.Dense.U910
import SphericalDesigns.Dense.U940
import SphericalDesigns.Dense.U972
import SphericalDesigns.Dense.U999

namespace SphericalDesigns.Dense
set_option maxHeartbeats 1600000
theorem allFinite : Span 127 1000 :=
  (Span.append (Span.append (Span.append (Span.append U200 U300) (Span.append U375 U425)) (Span.append (Span.append U475 U550) (Span.append U601 U655))) (Span.append (Span.append (Span.append U710 U755) (Span.append U804 U845)) (Span.append (Span.append U880 U910) (Span.append U940 (Span.append U972 U999)))))
end SphericalDesigns.Dense
