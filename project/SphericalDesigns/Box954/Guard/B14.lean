import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch14
import SphericalDesigns.Box954.Guard.R112
import SphericalDesigns.Box954.Guard.R113
import SphericalDesigns.Box954.Guard.R114
import SphericalDesigns.Box954.Guard.R115
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s112:∃a:FastDual.RawRow,Safe 112 a:=⟨_,n112,guard_112⟩
private theorem s113:∃a:FastDual.RawRow,Safe 113 a:=⟨_,n113,guard_113⟩
private theorem s114:∃a:FastDual.RawRow,Safe 114 a:=⟨_,n114,guard_114⟩
private theorem s115:∃a:FastDual.RawRow,Safe 115 a:=⟨_,n115,guard_115⟩
theorem batch14(i:Fin 4):∃a:FastDual.RawRow,Safe (112+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s112
 by_cases h1:i.val=1
 · rw[h1];exact s113
 by_cases h2:i.val=2
 · rw[h2];exact s114
 rw[show i.val=3 by omega];exact s115
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
