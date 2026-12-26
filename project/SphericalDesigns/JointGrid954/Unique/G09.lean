import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R144
import SphericalDesigns.JointGrid954.Unique.R145
import SphericalDesigns.JointGrid954.Unique.R146
import SphericalDesigns.JointGrid954.Unique.R147
import SphericalDesigns.JointGrid954.Unique.R148
import SphericalDesigns.JointGrid954.Unique.R149
import SphericalDesigns.JointGrid954.Unique.R150
import SphericalDesigns.JointGrid954.Unique.R151
import SphericalDesigns.JointGrid954.Unique.R152
import SphericalDesigns.JointGrid954.Unique.R153
import SphericalDesigns.JointGrid954.Unique.R154
import SphericalDesigns.JointGrid954.Unique.R155
import SphericalDesigns.JointGrid954.Unique.R156
import SphericalDesigns.JointGrid954.Unique.R157
import SphericalDesigns.JointGrid954.Unique.R158
import SphericalDesigns.JointGrid954.Unique.R159
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group9:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 144 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution144 k
 by_cases w:t.val=1
 · rw[w]; exact solution145 k
 by_cases w:t.val=2
 · rw[w]; exact solution146 k
 by_cases w:t.val=3
 · rw[w]; exact solution147 k
 by_cases w:t.val=4
 · rw[w]; exact solution148 k
 by_cases w:t.val=5
 · rw[w]; exact solution149 k
 by_cases w:t.val=6
 · rw[w]; exact solution150 k
 by_cases w:t.val=7
 · rw[w]; exact solution151 k
 by_cases w:t.val=8
 · rw[w]; exact solution152 k
 by_cases w:t.val=9
 · rw[w]; exact solution153 k
 by_cases w:t.val=10
 · rw[w]; exact solution154 k
 by_cases w:t.val=11
 · rw[w]; exact solution155 k
 by_cases w:t.val=12
 · rw[w]; exact solution156 k
 by_cases w:t.val=13
 · rw[w]; exact solution157 k
 by_cases w:t.val=14
 · rw[w]; exact solution158 k
 have w:t.val=15:=by omega
 rw[w];exact solution159 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
