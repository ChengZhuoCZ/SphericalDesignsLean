import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R176
import SphericalDesigns.JointGrid954.Unique.R177
import SphericalDesigns.JointGrid954.Unique.R178
import SphericalDesigns.JointGrid954.Unique.R179
import SphericalDesigns.JointGrid954.Unique.R180
import SphericalDesigns.JointGrid954.Unique.R181
import SphericalDesigns.JointGrid954.Unique.R182
import SphericalDesigns.JointGrid954.Unique.R183
import SphericalDesigns.JointGrid954.Unique.R184
import SphericalDesigns.JointGrid954.Unique.R185
import SphericalDesigns.JointGrid954.Unique.R186
import SphericalDesigns.JointGrid954.Unique.R187
import SphericalDesigns.JointGrid954.Unique.R188
import SphericalDesigns.JointGrid954.Unique.R189
import SphericalDesigns.JointGrid954.Unique.R190
import SphericalDesigns.JointGrid954.Unique.R191
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group11:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 176 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution176 k
 by_cases w:t.val=1
 · rw[w]; exact solution177 k
 by_cases w:t.val=2
 · rw[w]; exact solution178 k
 by_cases w:t.val=3
 · rw[w]; exact solution179 k
 by_cases w:t.val=4
 · rw[w]; exact solution180 k
 by_cases w:t.val=5
 · rw[w]; exact solution181 k
 by_cases w:t.val=6
 · rw[w]; exact solution182 k
 by_cases w:t.val=7
 · rw[w]; exact solution183 k
 by_cases w:t.val=8
 · rw[w]; exact solution184 k
 by_cases w:t.val=9
 · rw[w]; exact solution185 k
 by_cases w:t.val=10
 · rw[w]; exact solution186 k
 by_cases w:t.val=11
 · rw[w]; exact solution187 k
 by_cases w:t.val=12
 · rw[w]; exact solution188 k
 by_cases w:t.val=13
 · rw[w]; exact solution189 k
 by_cases w:t.val=14
 · rw[w]; exact solution190 k
 have w:t.val=15:=by omega
 rw[w];exact solution191 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
