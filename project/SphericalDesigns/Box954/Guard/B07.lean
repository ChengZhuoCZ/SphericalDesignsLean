import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch07
import SphericalDesigns.Box954.Guard.R056
import SphericalDesigns.Box954.Guard.R057
import SphericalDesigns.Box954.Guard.R058
import SphericalDesigns.Box954.Guard.R059
import SphericalDesigns.Box954.Guard.R060
import SphericalDesigns.Box954.Guard.R061
import SphericalDesigns.Box954.Guard.R062
import SphericalDesigns.Box954.Guard.R063
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s56:∃a:FastDual.RawRow,Safe 56 a:=⟨_,n56,guard_56⟩
private theorem s57:∃a:FastDual.RawRow,Safe 57 a:=⟨_,n57,guard_57⟩
private theorem s58:∃a:FastDual.RawRow,Safe 58 a:=⟨_,n58,guard_58⟩
private theorem s59:∃a:FastDual.RawRow,Safe 59 a:=⟨_,n59,guard_59⟩
private theorem s60:∃a:FastDual.RawRow,Safe 60 a:=⟨_,n60,guard_60⟩
private theorem s61:∃a:FastDual.RawRow,Safe 61 a:=⟨_,n61,guard_61⟩
private theorem s62:∃a:FastDual.RawRow,Safe 62 a:=⟨_,n62,guard_62⟩
private theorem s63:∃a:FastDual.RawRow,Safe 63 a:=⟨_,n63,guard_63⟩
theorem batch7(i:Fin 8):∃a:FastDual.RawRow,Safe (56+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s56
 by_cases h1:i.val=1
 · rw[h1];exact s57
 by_cases h2:i.val=2
 · rw[h2];exact s58
 by_cases h3:i.val=3
 · rw[h3];exact s59
 by_cases h4:i.val=4
 · rw[h4];exact s60
 by_cases h5:i.val=5
 · rw[h5];exact s61
 by_cases h6:i.val=6
 · rw[h6];exact s62
 rw[show i.val=7 by omega];exact s63
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
