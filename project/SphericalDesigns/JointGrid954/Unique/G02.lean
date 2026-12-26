import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R032
import SphericalDesigns.JointGrid954.Unique.R033
import SphericalDesigns.JointGrid954.Unique.R034
import SphericalDesigns.JointGrid954.Unique.R035
import SphericalDesigns.JointGrid954.Unique.R036
import SphericalDesigns.JointGrid954.Unique.R037
import SphericalDesigns.JointGrid954.Unique.R038
import SphericalDesigns.JointGrid954.Unique.R039
import SphericalDesigns.JointGrid954.Unique.R040
import SphericalDesigns.JointGrid954.Unique.R041
import SphericalDesigns.JointGrid954.Unique.R042
import SphericalDesigns.JointGrid954.Unique.R043
import SphericalDesigns.JointGrid954.Unique.R044
import SphericalDesigns.JointGrid954.Unique.R045
import SphericalDesigns.JointGrid954.Unique.R046
import SphericalDesigns.JointGrid954.Unique.R047
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group2:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 32 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution32 k
 by_cases w:t.val=1
 · rw[w]; exact solution33 k
 by_cases w:t.val=2
 · rw[w]; exact solution34 k
 by_cases w:t.val=3
 · rw[w]; exact solution35 k
 by_cases w:t.val=4
 · rw[w]; exact solution36 k
 by_cases w:t.val=5
 · rw[w]; exact solution37 k
 by_cases w:t.val=6
 · rw[w]; exact solution38 k
 by_cases w:t.val=7
 · rw[w]; exact solution39 k
 by_cases w:t.val=8
 · rw[w]; exact solution40 k
 by_cases w:t.val=9
 · rw[w]; exact solution41 k
 by_cases w:t.val=10
 · rw[w]; exact solution42 k
 by_cases w:t.val=11
 · rw[w]; exact solution43 k
 by_cases w:t.val=12
 · rw[w]; exact solution44 k
 by_cases w:t.val=13
 · rw[w]; exact solution45 k
 by_cases w:t.val=14
 · rw[w]; exact solution46 k
 have w:t.val=15:=by omega
 rw[w];exact solution47 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
