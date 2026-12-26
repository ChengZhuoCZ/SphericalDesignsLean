import SphericalDesigns.Box954.Guard.Type
import SphericalDesigns.Box954.Dual.Bunch02
import SphericalDesigns.Box954.Guard.R016
import SphericalDesigns.Box954.Guard.R017
import SphericalDesigns.Box954.Guard.R018
import SphericalDesigns.Box954.Guard.R019
import SphericalDesigns.Box954.Guard.R020
import SphericalDesigns.Box954.Guard.R021
import SphericalDesigns.Box954.Guard.R022
import SphericalDesigns.Box954.Guard.R023
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
open FastDual NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
private theorem s16:∃a:FastDual.RawRow,Safe 16 a:=⟨_,n16,guard_16⟩
private theorem s17:∃a:FastDual.RawRow,Safe 17 a:=⟨_,n17,guard_17⟩
private theorem s18:∃a:FastDual.RawRow,Safe 18 a:=⟨_,n18,guard_18⟩
private theorem s19:∃a:FastDual.RawRow,Safe 19 a:=⟨_,n19,guard_19⟩
private theorem s20:∃a:FastDual.RawRow,Safe 20 a:=⟨_,n20,guard_20⟩
private theorem s21:∃a:FastDual.RawRow,Safe 21 a:=⟨_,n21,guard_21⟩
private theorem s22:∃a:FastDual.RawRow,Safe 22 a:=⟨_,n22,guard_22⟩
private theorem s23:∃a:FastDual.RawRow,Safe 23 a:=⟨_,n23,guard_23⟩
theorem batch2(i:Fin 8):∃a:FastDual.RawRow,Safe (16+i.val) a:=by
 by_cases h0:i.val=0
 · rw[h0];exact s16
 by_cases h1:i.val=1
 · rw[h1];exact s17
 by_cases h2:i.val=2
 · rw[h2];exact s18
 by_cases h3:i.val=3
 · rw[h3];exact s19
 by_cases h4:i.val=4
 · rw[h4];exact s20
 by_cases h5:i.val=5
 · rw[h5];exact s21
 by_cases h6:i.val=6
 · rw[h6];exact s22
 rw[show i.val=7 by omega];exact s23
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
