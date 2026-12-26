import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch06
import SphericalDesigns.Box954.Guard.R048
import SphericalDesigns.Box954.Guard.R049
import SphericalDesigns.Box954.Guard.R050
import SphericalDesigns.Box954.Guard.R051
import SphericalDesigns.Box954.Guard.R052
import SphericalDesigns.Box954.Guard.R053
import SphericalDesigns.Box954.Guard.R054
import SphericalDesigns.Box954.Guard.R055
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s48:∃a:FastDual.RawRow,Safe 48 a:=⟨_,n48,guard_48⟩
private theorem s49:∃a:FastDual.RawRow,Safe 49 a:=⟨_,n49,guard_49⟩
private theorem s50:∃a:FastDual.RawRow,Safe 50 a:=⟨_,n50,guard_50⟩
private theorem s51:∃a:FastDual.RawRow,Safe 51 a:=⟨_,n51,guard_51⟩
private theorem s52:∃a:FastDual.RawRow,Safe 52 a:=⟨_,n52,guard_52⟩
private theorem s53:∃a:FastDual.RawRow,Safe 53 a:=⟨_,n53,guard_53⟩
private theorem s54:∃a:FastDual.RawRow,Safe 54 a:=⟨_,n54,guard_54⟩
private theorem s55:∃a:FastDual.RawRow,Safe 55 a:=⟨_,n55,guard_55⟩
theorem batch6(i:Fin 8):∃a:FastDual.RawRow,Safe (48+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s48
 by_cases h1:i.val=1
 · rw[h1];exact s49
 by_cases h2:i.val=2
 · rw[h2];exact s50
 by_cases h3:i.val=3
 · rw[h3];exact s51
 by_cases h4:i.val=4
 · rw[h4];exact s52
 by_cases h5:i.val=5
 · rw[h5];exact s53
 by_cases h6:i.val=6
 · rw[h6];exact s54
 rw[show i.val=7 by omega];exact s55
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
