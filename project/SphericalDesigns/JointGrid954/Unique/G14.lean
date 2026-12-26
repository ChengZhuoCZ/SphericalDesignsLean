import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R224
import SphericalDesigns.JointGrid954.Unique.R225
import SphericalDesigns.JointGrid954.Unique.R226
import SphericalDesigns.JointGrid954.Unique.R227
import SphericalDesigns.JointGrid954.Unique.R228
import SphericalDesigns.JointGrid954.Unique.R229
import SphericalDesigns.JointGrid954.Unique.R230
import SphericalDesigns.JointGrid954.Unique.R231
import SphericalDesigns.JointGrid954.Unique.R232
import SphericalDesigns.JointGrid954.Unique.R233
import SphericalDesigns.JointGrid954.Unique.R234
import SphericalDesigns.JointGrid954.Unique.R235
import SphericalDesigns.JointGrid954.Unique.R236
import SphericalDesigns.JointGrid954.Unique.R237
import SphericalDesigns.JointGrid954.Unique.R238
import SphericalDesigns.JointGrid954.Unique.R239
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group14:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 224 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution224 k
 by_cases w:t.val=1
 · rw[w]; exact solution225 k
 by_cases w:t.val=2
 · rw[w]; exact solution226 k
 by_cases w:t.val=3
 · rw[w]; exact solution227 k
 by_cases w:t.val=4
 · rw[w]; exact solution228 k
 by_cases w:t.val=5
 · rw[w]; exact solution229 k
 by_cases w:t.val=6
 · rw[w]; exact solution230 k
 by_cases w:t.val=7
 · rw[w]; exact solution231 k
 by_cases w:t.val=8
 · rw[w]; exact solution232 k
 by_cases w:t.val=9
 · rw[w]; exact solution233 k
 by_cases w:t.val=10
 · rw[w]; exact solution234 k
 by_cases w:t.val=11
 · rw[w]; exact solution235 k
 by_cases w:t.val=12
 · rw[w]; exact solution236 k
 by_cases w:t.val=13
 · rw[w]; exact solution237 k
 by_cases w:t.val=14
 · rw[w]; exact solution238 k
 have w:t.val=15:=by omega
 rw[w];exact solution239 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
