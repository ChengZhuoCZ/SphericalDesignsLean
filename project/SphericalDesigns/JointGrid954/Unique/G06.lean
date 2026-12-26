import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R096
import SphericalDesigns.JointGrid954.Unique.R097
import SphericalDesigns.JointGrid954.Unique.R098
import SphericalDesigns.JointGrid954.Unique.R099
import SphericalDesigns.JointGrid954.Unique.R100
import SphericalDesigns.JointGrid954.Unique.R101
import SphericalDesigns.JointGrid954.Unique.R102
import SphericalDesigns.JointGrid954.Unique.R103
import SphericalDesigns.JointGrid954.Unique.R104
import SphericalDesigns.JointGrid954.Unique.R105
import SphericalDesigns.JointGrid954.Unique.R106
import SphericalDesigns.JointGrid954.Unique.R107
import SphericalDesigns.JointGrid954.Unique.R108
import SphericalDesigns.JointGrid954.Unique.R109
import SphericalDesigns.JointGrid954.Unique.R110
import SphericalDesigns.JointGrid954.Unique.R111
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group6:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 96 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution96 k
 by_cases w:t.val=1
 · rw[w]; exact solution97 k
 by_cases w:t.val=2
 · rw[w]; exact solution98 k
 by_cases w:t.val=3
 · rw[w]; exact solution99 k
 by_cases w:t.val=4
 · rw[w]; exact solution100 k
 by_cases w:t.val=5
 · rw[w]; exact solution101 k
 by_cases w:t.val=6
 · rw[w]; exact solution102 k
 by_cases w:t.val=7
 · rw[w]; exact solution103 k
 by_cases w:t.val=8
 · rw[w]; exact solution104 k
 by_cases w:t.val=9
 · rw[w]; exact solution105 k
 by_cases w:t.val=10
 · rw[w]; exact solution106 k
 by_cases w:t.val=11
 · rw[w]; exact solution107 k
 by_cases w:t.val=12
 · rw[w]; exact solution108 k
 by_cases w:t.val=13
 · rw[w]; exact solution109 k
 by_cases w:t.val=14
 · rw[w]; exact solution110 k
 have w:t.val=15:=by omega
 rw[w];exact solution111 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
