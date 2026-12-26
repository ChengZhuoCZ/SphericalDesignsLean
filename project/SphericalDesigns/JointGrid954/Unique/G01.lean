import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R016
import SphericalDesigns.JointGrid954.Unique.R017
import SphericalDesigns.JointGrid954.Unique.R018
import SphericalDesigns.JointGrid954.Unique.R019
import SphericalDesigns.JointGrid954.Unique.R020
import SphericalDesigns.JointGrid954.Unique.R021
import SphericalDesigns.JointGrid954.Unique.R022
import SphericalDesigns.JointGrid954.Unique.R023
import SphericalDesigns.JointGrid954.Unique.R024
import SphericalDesigns.JointGrid954.Unique.R025
import SphericalDesigns.JointGrid954.Unique.R026
import SphericalDesigns.JointGrid954.Unique.R027
import SphericalDesigns.JointGrid954.Unique.R028
import SphericalDesigns.JointGrid954.Unique.R029
import SphericalDesigns.JointGrid954.Unique.R030
import SphericalDesigns.JointGrid954.Unique.R031
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group1:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 16 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution16 k
 by_cases w:t.val=1
 · rw[w]; exact solution17 k
 by_cases w:t.val=2
 · rw[w]; exact solution18 k
 by_cases w:t.val=3
 · rw[w]; exact solution19 k
 by_cases w:t.val=4
 · rw[w]; exact solution20 k
 by_cases w:t.val=5
 · rw[w]; exact solution21 k
 by_cases w:t.val=6
 · rw[w]; exact solution22 k
 by_cases w:t.val=7
 · rw[w]; exact solution23 k
 by_cases w:t.val=8
 · rw[w]; exact solution24 k
 by_cases w:t.val=9
 · rw[w]; exact solution25 k
 by_cases w:t.val=10
 · rw[w]; exact solution26 k
 by_cases w:t.val=11
 · rw[w]; exact solution27 k
 by_cases w:t.val=12
 · rw[w]; exact solution28 k
 by_cases w:t.val=13
 · rw[w]; exact solution29 k
 by_cases w:t.val=14
 · rw[w]; exact solution30 k
 have w:t.val=15:=by omega
 rw[w];exact solution31 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
