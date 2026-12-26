import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R112
import SphericalDesigns.JointGrid954.Unique.R113
import SphericalDesigns.JointGrid954.Unique.R114
import SphericalDesigns.JointGrid954.Unique.R115
import SphericalDesigns.JointGrid954.Unique.R116
import SphericalDesigns.JointGrid954.Unique.R117
import SphericalDesigns.JointGrid954.Unique.R118
import SphericalDesigns.JointGrid954.Unique.R119
import SphericalDesigns.JointGrid954.Unique.R120
import SphericalDesigns.JointGrid954.Unique.R121
import SphericalDesigns.JointGrid954.Unique.R122
import SphericalDesigns.JointGrid954.Unique.R123
import SphericalDesigns.JointGrid954.Unique.R124
import SphericalDesigns.JointGrid954.Unique.R125
import SphericalDesigns.JointGrid954.Unique.R126
import SphericalDesigns.JointGrid954.Unique.R127
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group7:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 112 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution112 k
 by_cases w:t.val=1
 · rw[w]; exact solution113 k
 by_cases w:t.val=2
 · rw[w]; exact solution114 k
 by_cases w:t.val=3
 · rw[w]; exact solution115 k
 by_cases w:t.val=4
 · rw[w]; exact solution116 k
 by_cases w:t.val=5
 · rw[w]; exact solution117 k
 by_cases w:t.val=6
 · rw[w]; exact solution118 k
 by_cases w:t.val=7
 · rw[w]; exact solution119 k
 by_cases w:t.val=8
 · rw[w]; exact solution120 k
 by_cases w:t.val=9
 · rw[w]; exact solution121 k
 by_cases w:t.val=10
 · rw[w]; exact solution122 k
 by_cases w:t.val=11
 · rw[w]; exact solution123 k
 by_cases w:t.val=12
 · rw[w]; exact solution124 k
 by_cases w:t.val=13
 · rw[w]; exact solution125 k
 by_cases w:t.val=14
 · rw[w]; exact solution126 k
 have w:t.val=15:=by omega
 rw[w];exact solution127 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
