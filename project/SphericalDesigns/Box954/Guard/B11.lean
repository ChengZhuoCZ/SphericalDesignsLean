import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch11
import SphericalDesigns.Box954.Guard.R088
import SphericalDesigns.Box954.Guard.R089
import SphericalDesigns.Box954.Guard.R090
import SphericalDesigns.Box954.Guard.R091
import SphericalDesigns.Box954.Guard.R092
import SphericalDesigns.Box954.Guard.R093
import SphericalDesigns.Box954.Guard.R094
import SphericalDesigns.Box954.Guard.R095
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s88:∃a:FastDual.RawRow,Safe 88 a:=⟨_,n88,guard_88⟩
private theorem s89:∃a:FastDual.RawRow,Safe 89 a:=⟨_,n89,guard_89⟩
private theorem s90:∃a:FastDual.RawRow,Safe 90 a:=⟨_,n90,guard_90⟩
private theorem s91:∃a:FastDual.RawRow,Safe 91 a:=⟨_,n91,guard_91⟩
private theorem s92:∃a:FastDual.RawRow,Safe 92 a:=⟨_,n92,guard_92⟩
private theorem s93:∃a:FastDual.RawRow,Safe 93 a:=⟨_,n93,guard_93⟩
private theorem s94:∃a:FastDual.RawRow,Safe 94 a:=⟨_,n94,guard_94⟩
private theorem s95:∃a:FastDual.RawRow,Safe 95 a:=⟨_,n95,guard_95⟩
theorem batch11(i:Fin 8):∃a:FastDual.RawRow,Safe (88+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s88
 by_cases h1:i.val=1
 · rw[h1];exact s89
 by_cases h2:i.val=2
 · rw[h2];exact s90
 by_cases h3:i.val=3
 · rw[h3];exact s91
 by_cases h4:i.val=4
 · rw[h4];exact s92
 by_cases h5:i.val=5
 · rw[h5];exact s93
 by_cases h6:i.val=6
 · rw[h6];exact s94
 rw[show i.val=7 by omega];exact s95
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
