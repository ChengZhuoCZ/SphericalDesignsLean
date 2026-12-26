import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch01
import SphericalDesigns.Box954.Guard.R008
import SphericalDesigns.Box954.Guard.R009
import SphericalDesigns.Box954.Guard.R010
import SphericalDesigns.Box954.Guard.R011
import SphericalDesigns.Box954.Guard.R012
import SphericalDesigns.Box954.Guard.R013
import SphericalDesigns.Box954.Guard.R014
import SphericalDesigns.Box954.Guard.R015
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s8:∃a:FastDual.RawRow,Safe 8 a:=⟨_,n8,guard_8⟩
private theorem s9:∃a:FastDual.RawRow,Safe 9 a:=⟨_,n9,guard_9⟩
private theorem s10:∃a:FastDual.RawRow,Safe 10 a:=⟨_,n10,guard_10⟩
private theorem s11:∃a:FastDual.RawRow,Safe 11 a:=⟨_,n11,guard_11⟩
private theorem s12:∃a:FastDual.RawRow,Safe 12 a:=⟨_,n12,guard_12⟩
private theorem s13:∃a:FastDual.RawRow,Safe 13 a:=⟨_,n13,guard_13⟩
private theorem s14:∃a:FastDual.RawRow,Safe 14 a:=⟨_,n14,guard_14⟩
private theorem s15:∃a:FastDual.RawRow,Safe 15 a:=⟨_,n15,guard_15⟩
theorem batch1(i:Fin 8):∃a:FastDual.RawRow,Safe (8+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s8
 by_cases h1:i.val=1
 · rw[h1];exact s9
 by_cases h2:i.val=2
 · rw[h2];exact s10
 by_cases h3:i.val=3
 · rw[h3];exact s11
 by_cases h4:i.val=4
 · rw[h4];exact s12
 by_cases h5:i.val=5
 · rw[h5];exact s13
 by_cases h6:i.val=6
 · rw[h6];exact s14
 rw[show i.val=7 by omega];exact s15
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
