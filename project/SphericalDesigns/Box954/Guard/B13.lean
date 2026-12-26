import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch13
import SphericalDesigns.Box954.Guard.R104
import SphericalDesigns.Box954.Guard.R105
import SphericalDesigns.Box954.Guard.R106
import SphericalDesigns.Box954.Guard.R107
import SphericalDesigns.Box954.Guard.R108
import SphericalDesigns.Box954.Guard.R109
import SphericalDesigns.Box954.Guard.R110
import SphericalDesigns.Box954.Guard.R111
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s104:∃a:FastDual.RawRow,Safe 104 a:=⟨_,n104,guard_104⟩
private theorem s105:∃a:FastDual.RawRow,Safe 105 a:=⟨_,n105,guard_105⟩
private theorem s106:∃a:FastDual.RawRow,Safe 106 a:=⟨_,n106,guard_106⟩
private theorem s107:∃a:FastDual.RawRow,Safe 107 a:=⟨_,n107,guard_107⟩
private theorem s108:∃a:FastDual.RawRow,Safe 108 a:=⟨_,n108,guard_108⟩
private theorem s109:∃a:FastDual.RawRow,Safe 109 a:=⟨_,n109,guard_109⟩
private theorem s110:∃a:FastDual.RawRow,Safe 110 a:=⟨_,n110,guard_110⟩
private theorem s111:∃a:FastDual.RawRow,Safe 111 a:=⟨_,n111,guard_111⟩
theorem batch13(i:Fin 8):∃a:FastDual.RawRow,Safe (104+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s104
 by_cases h1:i.val=1
 · rw[h1];exact s105
 by_cases h2:i.val=2
 · rw[h2];exact s106
 by_cases h3:i.val=3
 · rw[h3];exact s107
 by_cases h4:i.val=4
 · rw[h4];exact s108
 by_cases h5:i.val=5
 · rw[h5];exact s109
 by_cases h6:i.val=6
 · rw[h6];exact s110
 rw[show i.val=7 by omega];exact s111
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
