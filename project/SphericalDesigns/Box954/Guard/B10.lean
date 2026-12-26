import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch10
import SphericalDesigns.Box954.Guard.R080
import SphericalDesigns.Box954.Guard.R081
import SphericalDesigns.Box954.Guard.R082
import SphericalDesigns.Box954.Guard.R083
import SphericalDesigns.Box954.Guard.R084
import SphericalDesigns.Box954.Guard.R085
import SphericalDesigns.Box954.Guard.R086
import SphericalDesigns.Box954.Guard.R087
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s80:∃a:FastDual.RawRow,Safe 80 a:=⟨_,n80,guard_80⟩
private theorem s81:∃a:FastDual.RawRow,Safe 81 a:=⟨_,n81,guard_81⟩
private theorem s82:∃a:FastDual.RawRow,Safe 82 a:=⟨_,n82,guard_82⟩
private theorem s83:∃a:FastDual.RawRow,Safe 83 a:=⟨_,n83,guard_83⟩
private theorem s84:∃a:FastDual.RawRow,Safe 84 a:=⟨_,n84,guard_84⟩
private theorem s85:∃a:FastDual.RawRow,Safe 85 a:=⟨_,n85,guard_85⟩
private theorem s86:∃a:FastDual.RawRow,Safe 86 a:=⟨_,n86,guard_86⟩
private theorem s87:∃a:FastDual.RawRow,Safe 87 a:=⟨_,n87,guard_87⟩
theorem batch10(i:Fin 8):∃a:FastDual.RawRow,Safe (80+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s80
 by_cases h1:i.val=1
 · rw[h1];exact s81
 by_cases h2:i.val=2
 · rw[h2];exact s82
 by_cases h3:i.val=3
 · rw[h3];exact s83
 by_cases h4:i.val=4
 · rw[h4];exact s84
 by_cases h5:i.val=5
 · rw[h5];exact s85
 by_cases h6:i.val=6
 · rw[h6];exact s86
 rw[show i.val=7 by omega];exact s87
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
