import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R192
import SphericalDesigns.JointGrid954.Unique.R193
import SphericalDesigns.JointGrid954.Unique.R194
import SphericalDesigns.JointGrid954.Unique.R195
import SphericalDesigns.JointGrid954.Unique.R196
import SphericalDesigns.JointGrid954.Unique.R197
import SphericalDesigns.JointGrid954.Unique.R198
import SphericalDesigns.JointGrid954.Unique.R199
import SphericalDesigns.JointGrid954.Unique.R200
import SphericalDesigns.JointGrid954.Unique.R201
import SphericalDesigns.JointGrid954.Unique.R202
import SphericalDesigns.JointGrid954.Unique.R203
import SphericalDesigns.JointGrid954.Unique.R204
import SphericalDesigns.JointGrid954.Unique.R205
import SphericalDesigns.JointGrid954.Unique.R206
import SphericalDesigns.JointGrid954.Unique.R207
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group12:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 192 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution192 k
 by_cases w:t.val=1
 · rw[w]; exact solution193 k
 by_cases w:t.val=2
 · rw[w]; exact solution194 k
 by_cases w:t.val=3
 · rw[w]; exact solution195 k
 by_cases w:t.val=4
 · rw[w]; exact solution196 k
 by_cases w:t.val=5
 · rw[w]; exact solution197 k
 by_cases w:t.val=6
 · rw[w]; exact solution198 k
 by_cases w:t.val=7
 · rw[w]; exact solution199 k
 by_cases w:t.val=8
 · rw[w]; exact solution200 k
 by_cases w:t.val=9
 · rw[w]; exact solution201 k
 by_cases w:t.val=10
 · rw[w]; exact solution202 k
 by_cases w:t.val=11
 · rw[w]; exact solution203 k
 by_cases w:t.val=12
 · rw[w]; exact solution204 k
 by_cases w:t.val=13
 · rw[w]; exact solution205 k
 by_cases w:t.val=14
 · rw[w]; exact solution206 k
 have w:t.val=15:=by omega
 rw[w];exact solution207 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
