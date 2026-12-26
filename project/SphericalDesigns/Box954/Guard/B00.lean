import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch00
import SphericalDesigns.Box954.Guard.R000
import SphericalDesigns.Box954.Guard.R001
import SphericalDesigns.Box954.Guard.R002
import SphericalDesigns.Box954.Guard.R003
import SphericalDesigns.Box954.Guard.R004
import SphericalDesigns.Box954.Guard.R005
import SphericalDesigns.Box954.Guard.R006
import SphericalDesigns.Box954.Guard.R007
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s0:∃a:FastDual.RawRow,Safe 0 a:=⟨_,n0,guard_0⟩
private theorem s1:∃a:FastDual.RawRow,Safe 1 a:=⟨_,n1,guard_1⟩
private theorem s2:∃a:FastDual.RawRow,Safe 2 a:=⟨_,n2,guard_2⟩
private theorem s3:∃a:FastDual.RawRow,Safe 3 a:=⟨_,n3,guard_3⟩
private theorem s4:∃a:FastDual.RawRow,Safe 4 a:=⟨_,n4,guard_4⟩
private theorem s5:∃a:FastDual.RawRow,Safe 5 a:=⟨_,n5,guard_5⟩
private theorem s6:∃a:FastDual.RawRow,Safe 6 a:=⟨_,n6,guard_6⟩
private theorem s7:∃a:FastDual.RawRow,Safe 7 a:=⟨_,n7,guard_7⟩
theorem batch0(i:Fin 8):∃a:FastDual.RawRow,Safe (0+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s0
 by_cases h1:i.val=1
 · rw[h1];exact s1
 by_cases h2:i.val=2
 · rw[h2];exact s2
 by_cases h3:i.val=3
 · rw[h3];exact s3
 by_cases h4:i.val=4
 · rw[h4];exact s4
 by_cases h5:i.val=5
 · rw[h5];exact s5
 by_cases h6:i.val=6
 · rw[h6];exact s6
 rw[show i.val=7 by omega];exact s7
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
