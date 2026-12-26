import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R080
import SphericalDesigns.JointGrid954.Unique.R081
import SphericalDesigns.JointGrid954.Unique.R082
import SphericalDesigns.JointGrid954.Unique.R083
import SphericalDesigns.JointGrid954.Unique.R084
import SphericalDesigns.JointGrid954.Unique.R085
import SphericalDesigns.JointGrid954.Unique.R086
import SphericalDesigns.JointGrid954.Unique.R087
import SphericalDesigns.JointGrid954.Unique.R088
import SphericalDesigns.JointGrid954.Unique.R089
import SphericalDesigns.JointGrid954.Unique.R090
import SphericalDesigns.JointGrid954.Unique.R091
import SphericalDesigns.JointGrid954.Unique.R092
import SphericalDesigns.JointGrid954.Unique.R093
import SphericalDesigns.JointGrid954.Unique.R094
import SphericalDesigns.JointGrid954.Unique.R095
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group5:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 80 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution80 k
 by_cases w:t.val=1
 · rw[w]; exact solution81 k
 by_cases w:t.val=2
 · rw[w]; exact solution82 k
 by_cases w:t.val=3
 · rw[w]; exact solution83 k
 by_cases w:t.val=4
 · rw[w]; exact solution84 k
 by_cases w:t.val=5
 · rw[w]; exact solution85 k
 by_cases w:t.val=6
 · rw[w]; exact solution86 k
 by_cases w:t.val=7
 · rw[w]; exact solution87 k
 by_cases w:t.val=8
 · rw[w]; exact solution88 k
 by_cases w:t.val=9
 · rw[w]; exact solution89 k
 by_cases w:t.val=10
 · rw[w]; exact solution90 k
 by_cases w:t.val=11
 · rw[w]; exact solution91 k
 by_cases w:t.val=12
 · rw[w]; exact solution92 k
 by_cases w:t.val=13
 · rw[w]; exact solution93 k
 by_cases w:t.val=14
 · rw[w]; exact solution94 k
 have w:t.val=15:=by omega
 rw[w];exact solution95 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
