import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R000
import SphericalDesigns.JointGrid954.Unique.R001
import SphericalDesigns.JointGrid954.Unique.R002
import SphericalDesigns.JointGrid954.Unique.R003
import SphericalDesigns.JointGrid954.Unique.R004
import SphericalDesigns.JointGrid954.Unique.R005
import SphericalDesigns.JointGrid954.Unique.R006
import SphericalDesigns.JointGrid954.Unique.R007
import SphericalDesigns.JointGrid954.Unique.R008
import SphericalDesigns.JointGrid954.Unique.R009
import SphericalDesigns.JointGrid954.Unique.R010
import SphericalDesigns.JointGrid954.Unique.R011
import SphericalDesigns.JointGrid954.Unique.R012
import SphericalDesigns.JointGrid954.Unique.R013
import SphericalDesigns.JointGrid954.Unique.R014
import SphericalDesigns.JointGrid954.Unique.R015
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group0:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 0 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution0 k
 by_cases w:t.val=1
 · rw[w]; exact solution1 k
 by_cases w:t.val=2
 · rw[w]; exact solution2 k
 by_cases w:t.val=3
 · rw[w]; exact solution3 k
 by_cases w:t.val=4
 · rw[w]; exact solution4 k
 by_cases w:t.val=5
 · rw[w]; exact solution5 k
 by_cases w:t.val=6
 · rw[w]; exact solution6 k
 by_cases w:t.val=7
 · rw[w]; exact solution7 k
 by_cases w:t.val=8
 · rw[w]; exact solution8 k
 by_cases w:t.val=9
 · rw[w]; exact solution9 k
 by_cases w:t.val=10
 · rw[w]; exact solution10 k
 by_cases w:t.val=11
 · rw[w]; exact solution11 k
 by_cases w:t.val=12
 · rw[w]; exact solution12 k
 by_cases w:t.val=13
 · rw[w]; exact solution13 k
 by_cases w:t.val=14
 · rw[w]; exact solution14 k
 have w:t.val=15:=by omega
 rw[w];exact solution15 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
