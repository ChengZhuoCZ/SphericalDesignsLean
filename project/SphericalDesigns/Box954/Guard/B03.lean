import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch03
import SphericalDesigns.Box954.Guard.R024
import SphericalDesigns.Box954.Guard.R025
import SphericalDesigns.Box954.Guard.R026
import SphericalDesigns.Box954.Guard.R027
import SphericalDesigns.Box954.Guard.R028
import SphericalDesigns.Box954.Guard.R029
import SphericalDesigns.Box954.Guard.R030
import SphericalDesigns.Box954.Guard.R031
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s24:∃a:FastDual.RawRow,Safe 24 a:=⟨_,n24,guard_24⟩
private theorem s25:∃a:FastDual.RawRow,Safe 25 a:=⟨_,n25,guard_25⟩
private theorem s26:∃a:FastDual.RawRow,Safe 26 a:=⟨_,n26,guard_26⟩
private theorem s27:∃a:FastDual.RawRow,Safe 27 a:=⟨_,n27,guard_27⟩
private theorem s28:∃a:FastDual.RawRow,Safe 28 a:=⟨_,n28,guard_28⟩
private theorem s29:∃a:FastDual.RawRow,Safe 29 a:=⟨_,n29,guard_29⟩
private theorem s30:∃a:FastDual.RawRow,Safe 30 a:=⟨_,n30,guard_30⟩
private theorem s31:∃a:FastDual.RawRow,Safe 31 a:=⟨_,n31,guard_31⟩
theorem batch3(i:Fin 8):∃a:FastDual.RawRow,Safe (24+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s24
 by_cases h1:i.val=1
 · rw[h1];exact s25
 by_cases h2:i.val=2
 · rw[h2];exact s26
 by_cases h3:i.val=3
 · rw[h3];exact s27
 by_cases h4:i.val=4
 · rw[h4];exact s28
 by_cases h5:i.val=5
 · rw[h5];exact s29
 by_cases h6:i.val=6
 · rw[h6];exact s30
 rw[show i.val=7 by omega];exact s31
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
