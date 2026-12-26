import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R160
import SphericalDesigns.JointGrid954.Unique.R161
import SphericalDesigns.JointGrid954.Unique.R162
import SphericalDesigns.JointGrid954.Unique.R163
import SphericalDesigns.JointGrid954.Unique.R164
import SphericalDesigns.JointGrid954.Unique.R165
import SphericalDesigns.JointGrid954.Unique.R166
import SphericalDesigns.JointGrid954.Unique.R167
import SphericalDesigns.JointGrid954.Unique.R168
import SphericalDesigns.JointGrid954.Unique.R169
import SphericalDesigns.JointGrid954.Unique.R170
import SphericalDesigns.JointGrid954.Unique.R171
import SphericalDesigns.JointGrid954.Unique.R172
import SphericalDesigns.JointGrid954.Unique.R173
import SphericalDesigns.JointGrid954.Unique.R174
import SphericalDesigns.JointGrid954.Unique.R175
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group10:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 160 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution160 k
 by_cases w:t.val=1
 · rw[w]; exact solution161 k
 by_cases w:t.val=2
 · rw[w]; exact solution162 k
 by_cases w:t.val=3
 · rw[w]; exact solution163 k
 by_cases w:t.val=4
 · rw[w]; exact solution164 k
 by_cases w:t.val=5
 · rw[w]; exact solution165 k
 by_cases w:t.val=6
 · rw[w]; exact solution166 k
 by_cases w:t.val=7
 · rw[w]; exact solution167 k
 by_cases w:t.val=8
 · rw[w]; exact solution168 k
 by_cases w:t.val=9
 · rw[w]; exact solution169 k
 by_cases w:t.val=10
 · rw[w]; exact solution170 k
 by_cases w:t.val=11
 · rw[w]; exact solution171 k
 by_cases w:t.val=12
 · rw[w]; exact solution172 k
 by_cases w:t.val=13
 · rw[w]; exact solution173 k
 by_cases w:t.val=14
 · rw[w]; exact solution174 k
 have w:t.val=15:=by omega
 rw[w];exact solution175 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
