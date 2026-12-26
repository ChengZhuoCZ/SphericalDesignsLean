import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R048
import SphericalDesigns.JointGrid954.Unique.R049
import SphericalDesigns.JointGrid954.Unique.R050
import SphericalDesigns.JointGrid954.Unique.R051
import SphericalDesigns.JointGrid954.Unique.R052
import SphericalDesigns.JointGrid954.Unique.R053
import SphericalDesigns.JointGrid954.Unique.R054
import SphericalDesigns.JointGrid954.Unique.R055
import SphericalDesigns.JointGrid954.Unique.R056
import SphericalDesigns.JointGrid954.Unique.R057
import SphericalDesigns.JointGrid954.Unique.R058
import SphericalDesigns.JointGrid954.Unique.R059
import SphericalDesigns.JointGrid954.Unique.R060
import SphericalDesigns.JointGrid954.Unique.R061
import SphericalDesigns.JointGrid954.Unique.R062
import SphericalDesigns.JointGrid954.Unique.R063
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group3:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 48 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution48 k
 by_cases w:t.val=1
 · rw[w]; exact solution49 k
 by_cases w:t.val=2
 · rw[w]; exact solution50 k
 by_cases w:t.val=3
 · rw[w]; exact solution51 k
 by_cases w:t.val=4
 · rw[w]; exact solution52 k
 by_cases w:t.val=5
 · rw[w]; exact solution53 k
 by_cases w:t.val=6
 · rw[w]; exact solution54 k
 by_cases w:t.val=7
 · rw[w]; exact solution55 k
 by_cases w:t.val=8
 · rw[w]; exact solution56 k
 by_cases w:t.val=9
 · rw[w]; exact solution57 k
 by_cases w:t.val=10
 · rw[w]; exact solution58 k
 by_cases w:t.val=11
 · rw[w]; exact solution59 k
 by_cases w:t.val=12
 · rw[w]; exact solution60 k
 by_cases w:t.val=13
 · rw[w]; exact solution61 k
 by_cases w:t.val=14
 · rw[w]; exact solution62 k
 have w:t.val=15:=by omega
 rw[w];exact solution63 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
