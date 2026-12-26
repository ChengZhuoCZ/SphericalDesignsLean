import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch08
import SphericalDesigns.Box954.Guard.R064
import SphericalDesigns.Box954.Guard.R065
import SphericalDesigns.Box954.Guard.R066
import SphericalDesigns.Box954.Guard.R067
import SphericalDesigns.Box954.Guard.R068
import SphericalDesigns.Box954.Guard.R069
import SphericalDesigns.Box954.Guard.R070
import SphericalDesigns.Box954.Guard.R071
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s64:∃a:FastDual.RawRow,Safe 64 a:=⟨_,n64,guard_64⟩
private theorem s65:∃a:FastDual.RawRow,Safe 65 a:=⟨_,n65,guard_65⟩
private theorem s66:∃a:FastDual.RawRow,Safe 66 a:=⟨_,n66,guard_66⟩
private theorem s67:∃a:FastDual.RawRow,Safe 67 a:=⟨_,n67,guard_67⟩
private theorem s68:∃a:FastDual.RawRow,Safe 68 a:=⟨_,n68,guard_68⟩
private theorem s69:∃a:FastDual.RawRow,Safe 69 a:=⟨_,n69,guard_69⟩
private theorem s70:∃a:FastDual.RawRow,Safe 70 a:=⟨_,n70,guard_70⟩
private theorem s71:∃a:FastDual.RawRow,Safe 71 a:=⟨_,n71,guard_71⟩
theorem batch8(i:Fin 8):∃a:FastDual.RawRow,Safe (64+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s64
 by_cases h1:i.val=1
 · rw[h1];exact s65
 by_cases h2:i.val=2
 · rw[h2];exact s66
 by_cases h3:i.val=3
 · rw[h3];exact s67
 by_cases h4:i.val=4
 · rw[h4];exact s68
 by_cases h5:i.val=5
 · rw[h5];exact s69
 by_cases h6:i.val=6
 · rw[h6];exact s70
 rw[show i.val=7 by omega];exact s71
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
