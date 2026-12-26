import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch09
import SphericalDesigns.Box954.Guard.R072
import SphericalDesigns.Box954.Guard.R073
import SphericalDesigns.Box954.Guard.R074
import SphericalDesigns.Box954.Guard.R075
import SphericalDesigns.Box954.Guard.R076
import SphericalDesigns.Box954.Guard.R077
import SphericalDesigns.Box954.Guard.R078
import SphericalDesigns.Box954.Guard.R079
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s72:∃a:FastDual.RawRow,Safe 72 a:=⟨_,n72,guard_72⟩
private theorem s73:∃a:FastDual.RawRow,Safe 73 a:=⟨_,n73,guard_73⟩
private theorem s74:∃a:FastDual.RawRow,Safe 74 a:=⟨_,n74,guard_74⟩
private theorem s75:∃a:FastDual.RawRow,Safe 75 a:=⟨_,n75,guard_75⟩
private theorem s76:∃a:FastDual.RawRow,Safe 76 a:=⟨_,n76,guard_76⟩
private theorem s77:∃a:FastDual.RawRow,Safe 77 a:=⟨_,n77,guard_77⟩
private theorem s78:∃a:FastDual.RawRow,Safe 78 a:=⟨_,n78,guard_78⟩
private theorem s79:∃a:FastDual.RawRow,Safe 79 a:=⟨_,n79,guard_79⟩
theorem batch9(i:Fin 8):∃a:FastDual.RawRow,Safe (72+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s72
 by_cases h1:i.val=1
 · rw[h1];exact s73
 by_cases h2:i.val=2
 · rw[h2];exact s74
 by_cases h3:i.val=3
 · rw[h3];exact s75
 by_cases h4:i.val=4
 · rw[h4];exact s76
 by_cases h5:i.val=5
 · rw[h5];exact s77
 by_cases h6:i.val=6
 · rw[h6];exact s78
 rw[show i.val=7 by omega];exact s79
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
