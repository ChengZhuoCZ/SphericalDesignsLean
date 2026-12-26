import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch05
import SphericalDesigns.Box954.Guard.R040
import SphericalDesigns.Box954.Guard.R041
import SphericalDesigns.Box954.Guard.R042
import SphericalDesigns.Box954.Guard.R043
import SphericalDesigns.Box954.Guard.R044
import SphericalDesigns.Box954.Guard.R045
import SphericalDesigns.Box954.Guard.R046
import SphericalDesigns.Box954.Guard.R047
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s40:∃a:FastDual.RawRow,Safe 40 a:=⟨_,n40,guard_40⟩
private theorem s41:∃a:FastDual.RawRow,Safe 41 a:=⟨_,n41,guard_41⟩
private theorem s42:∃a:FastDual.RawRow,Safe 42 a:=⟨_,n42,guard_42⟩
private theorem s43:∃a:FastDual.RawRow,Safe 43 a:=⟨_,n43,guard_43⟩
private theorem s44:∃a:FastDual.RawRow,Safe 44 a:=⟨_,n44,guard_44⟩
private theorem s45:∃a:FastDual.RawRow,Safe 45 a:=⟨_,n45,guard_45⟩
private theorem s46:∃a:FastDual.RawRow,Safe 46 a:=⟨_,n46,guard_46⟩
private theorem s47:∃a:FastDual.RawRow,Safe 47 a:=⟨_,n47,guard_47⟩
theorem batch5(i:Fin 8):∃a:FastDual.RawRow,Safe (40+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s40
 by_cases h1:i.val=1
 · rw[h1];exact s41
 by_cases h2:i.val=2
 · rw[h2];exact s42
 by_cases h3:i.val=3
 · rw[h3];exact s43
 by_cases h4:i.val=4
 · rw[h4];exact s44
 by_cases h5:i.val=5
 · rw[h5];exact s45
 by_cases h6:i.val=6
 · rw[h6];exact s46
 rw[show i.val=7 by omega];exact s47
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
