import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R208
import SphericalDesigns.JointGrid954.Unique.R209
import SphericalDesigns.JointGrid954.Unique.R210
import SphericalDesigns.JointGrid954.Unique.R211
import SphericalDesigns.JointGrid954.Unique.R212
import SphericalDesigns.JointGrid954.Unique.R213
import SphericalDesigns.JointGrid954.Unique.R214
import SphericalDesigns.JointGrid954.Unique.R215
import SphericalDesigns.JointGrid954.Unique.R216
import SphericalDesigns.JointGrid954.Unique.R217
import SphericalDesigns.JointGrid954.Unique.R218
import SphericalDesigns.JointGrid954.Unique.R219
import SphericalDesigns.JointGrid954.Unique.R220
import SphericalDesigns.JointGrid954.Unique.R221
import SphericalDesigns.JointGrid954.Unique.R222
import SphericalDesigns.JointGrid954.Unique.R223
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group13:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 208 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution208 k
 by_cases w:t.val=1
 · rw[w]; exact solution209 k
 by_cases w:t.val=2
 · rw[w]; exact solution210 k
 by_cases w:t.val=3
 · rw[w]; exact solution211 k
 by_cases w:t.val=4
 · rw[w]; exact solution212 k
 by_cases w:t.val=5
 · rw[w]; exact solution213 k
 by_cases w:t.val=6
 · rw[w]; exact solution214 k
 by_cases w:t.val=7
 · rw[w]; exact solution215 k
 by_cases w:t.val=8
 · rw[w]; exact solution216 k
 by_cases w:t.val=9
 · rw[w]; exact solution217 k
 by_cases w:t.val=10
 · rw[w]; exact solution218 k
 by_cases w:t.val=11
 · rw[w]; exact solution219 k
 by_cases w:t.val=12
 · rw[w]; exact solution220 k
 by_cases w:t.val=13
 · rw[w]; exact solution221 k
 by_cases w:t.val=14
 · rw[w]; exact solution222 k
 have w:t.val=15:=by omega
 rw[w];exact solution223 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
