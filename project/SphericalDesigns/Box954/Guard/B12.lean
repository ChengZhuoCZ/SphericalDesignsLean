import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch12
import SphericalDesigns.Box954.Guard.R096
import SphericalDesigns.Box954.Guard.R097
import SphericalDesigns.Box954.Guard.R098
import SphericalDesigns.Box954.Guard.R099
import SphericalDesigns.Box954.Guard.R100
import SphericalDesigns.Box954.Guard.R101
import SphericalDesigns.Box954.Guard.R102
import SphericalDesigns.Box954.Guard.R103
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s96:∃a:FastDual.RawRow,Safe 96 a:=⟨_,n96,guard_96⟩
private theorem s97:∃a:FastDual.RawRow,Safe 97 a:=⟨_,n97,guard_97⟩
private theorem s98:∃a:FastDual.RawRow,Safe 98 a:=⟨_,n98,guard_98⟩
private theorem s99:∃a:FastDual.RawRow,Safe 99 a:=⟨_,n99,guard_99⟩
private theorem s100:∃a:FastDual.RawRow,Safe 100 a:=⟨_,n100,guard_100⟩
private theorem s101:∃a:FastDual.RawRow,Safe 101 a:=⟨_,n101,guard_101⟩
private theorem s102:∃a:FastDual.RawRow,Safe 102 a:=⟨_,n102,guard_102⟩
private theorem s103:∃a:FastDual.RawRow,Safe 103 a:=⟨_,n103,guard_103⟩
theorem batch12(i:Fin 8):∃a:FastDual.RawRow,Safe (96+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s96
 by_cases h1:i.val=1
 · rw[h1];exact s97
 by_cases h2:i.val=2
 · rw[h2];exact s98
 by_cases h3:i.val=3
 · rw[h3];exact s99
 by_cases h4:i.val=4
 · rw[h4];exact s100
 by_cases h5:i.val=5
 · rw[h5];exact s101
 by_cases h6:i.val=6
 · rw[h6];exact s102
 rw[show i.val=7 by omega];exact s103
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
