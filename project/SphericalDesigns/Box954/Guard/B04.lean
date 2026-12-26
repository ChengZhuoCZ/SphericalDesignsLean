import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch04
import SphericalDesigns.Box954.Guard.R032
import SphericalDesigns.Box954.Guard.R033
import SphericalDesigns.Box954.Guard.R034
import SphericalDesigns.Box954.Guard.R035
import SphericalDesigns.Box954.Guard.R036
import SphericalDesigns.Box954.Guard.R037
import SphericalDesigns.Box954.Guard.R038
import SphericalDesigns.Box954.Guard.R039
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s32:∃a:FastDual.RawRow,Safe 32 a:=⟨_,n32,guard_32⟩
private theorem s33:∃a:FastDual.RawRow,Safe 33 a:=⟨_,n33,guard_33⟩
private theorem s34:∃a:FastDual.RawRow,Safe 34 a:=⟨_,n34,guard_34⟩
private theorem s35:∃a:FastDual.RawRow,Safe 35 a:=⟨_,n35,guard_35⟩
private theorem s36:∃a:FastDual.RawRow,Safe 36 a:=⟨_,n36,guard_36⟩
private theorem s37:∃a:FastDual.RawRow,Safe 37 a:=⟨_,n37,guard_37⟩
private theorem s38:∃a:FastDual.RawRow,Safe 38 a:=⟨_,n38,guard_38⟩
private theorem s39:∃a:FastDual.RawRow,Safe 39 a:=⟨_,n39,guard_39⟩
theorem batch4(i:Fin 8):∃a:FastDual.RawRow,Safe (32+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s32
 by_cases h1:i.val=1
 · rw[h1];exact s33
 by_cases h2:i.val=2
 · rw[h2];exact s34
 by_cases h3:i.val=3
 · rw[h3];exact s35
 by_cases h4:i.val=4
 · rw[h4];exact s36
 by_cases h5:i.val=5
 · rw[h5];exact s37
 by_cases h6:i.val=6
 · rw[h6];exact s38
 rw[show i.val=7 by omega];exact s39
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
