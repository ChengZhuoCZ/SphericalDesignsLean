import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R128
import SphericalDesigns.JointGrid954.Unique.R129
import SphericalDesigns.JointGrid954.Unique.R130
import SphericalDesigns.JointGrid954.Unique.R131
import SphericalDesigns.JointGrid954.Unique.R132
import SphericalDesigns.JointGrid954.Unique.R133
import SphericalDesigns.JointGrid954.Unique.R134
import SphericalDesigns.JointGrid954.Unique.R135
import SphericalDesigns.JointGrid954.Unique.R136
import SphericalDesigns.JointGrid954.Unique.R137
import SphericalDesigns.JointGrid954.Unique.R138
import SphericalDesigns.JointGrid954.Unique.R139
import SphericalDesigns.JointGrid954.Unique.R140
import SphericalDesigns.JointGrid954.Unique.R141
import SphericalDesigns.JointGrid954.Unique.R142
import SphericalDesigns.JointGrid954.Unique.R143
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group8:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 128 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution128 k
 by_cases w:t.val=1
 · rw[w]; exact solution129 k
 by_cases w:t.val=2
 · rw[w]; exact solution130 k
 by_cases w:t.val=3
 · rw[w]; exact solution131 k
 by_cases w:t.val=4
 · rw[w]; exact solution132 k
 by_cases w:t.val=5
 · rw[w]; exact solution133 k
 by_cases w:t.val=6
 · rw[w]; exact solution134 k
 by_cases w:t.val=7
 · rw[w]; exact solution135 k
 by_cases w:t.val=8
 · rw[w]; exact solution136 k
 by_cases w:t.val=9
 · rw[w]; exact solution137 k
 by_cases w:t.val=10
 · rw[w]; exact solution138 k
 by_cases w:t.val=11
 · rw[w]; exact solution139 k
 by_cases w:t.val=12
 · rw[w]; exact solution140 k
 by_cases w:t.val=13
 · rw[w]; exact solution141 k
 by_cases w:t.val=14
 · rw[w]; exact solution142 k
 have w:t.val=15:=by omega
 rw[w];exact solution143 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
