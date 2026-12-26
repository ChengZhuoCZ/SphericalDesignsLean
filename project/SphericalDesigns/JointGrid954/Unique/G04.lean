import SphericalDesigns.Box954.Stripes
import SphericalDesigns.JointGrid954.Unique.R064
import SphericalDesigns.JointGrid954.Unique.R065
import SphericalDesigns.JointGrid954.Unique.R066
import SphericalDesigns.JointGrid954.Unique.R067
import SphericalDesigns.JointGrid954.Unique.R068
import SphericalDesigns.JointGrid954.Unique.R069
import SphericalDesigns.JointGrid954.Unique.R070
import SphericalDesigns.JointGrid954.Unique.R071
import SphericalDesigns.JointGrid954.Unique.R072
import SphericalDesigns.JointGrid954.Unique.R073
import SphericalDesigns.JointGrid954.Unique.R074
import SphericalDesigns.JointGrid954.Unique.R075
import SphericalDesigns.JointGrid954.Unique.R076
import SphericalDesigns.JointGrid954.Unique.R077
import SphericalDesigns.JointGrid954.Unique.R078
import SphericalDesigns.JointGrid954.Unique.R079
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxHeartbeats 2000000
theorem group4:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 64 16:=by
 intro t k
 by_cases w:t.val=0
 · rw[w]; exact solution64 k
 by_cases w:t.val=1
 · rw[w]; exact solution65 k
 by_cases w:t.val=2
 · rw[w]; exact solution66 k
 by_cases w:t.val=3
 · rw[w]; exact solution67 k
 by_cases w:t.val=4
 · rw[w]; exact solution68 k
 by_cases w:t.val=5
 · rw[w]; exact solution69 k
 by_cases w:t.val=6
 · rw[w]; exact solution70 k
 by_cases w:t.val=7
 · rw[w]; exact solution71 k
 by_cases w:t.val=8
 · rw[w]; exact solution72 k
 by_cases w:t.val=9
 · rw[w]; exact solution73 k
 by_cases w:t.val=10
 · rw[w]; exact solution74 k
 by_cases w:t.val=11
 · rw[w]; exact solution75 k
 by_cases w:t.val=12
 · rw[w]; exact solution76 k
 by_cases w:t.val=13
 · rw[w]; exact solution77 k
 by_cases w:t.val=14
 · rw[w]; exact solution78 k
 have w:t.val=15:=by omega
 rw[w];exact solution79 k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
