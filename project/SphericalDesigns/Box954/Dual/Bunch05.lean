import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C040
import SphericalDesigns.Box954.Dual.C041
import SphericalDesigns.Box954.Dual.C042
import SphericalDesigns.Box954.Dual.C043
import SphericalDesigns.Box954.Dual.C044
import SphericalDesigns.Box954.Dual.C045
import SphericalDesigns.Box954.Dual.C046
import SphericalDesigns.Box954.Dual.C047
import SphericalDesigns.Box954.Merge.W040
import SphericalDesigns.Box954.Merge.W041
import SphericalDesigns.Box954.Merge.W042
import SphericalDesigns.Box954.Merge.W043
import SphericalDesigns.Box954.Merge.W044
import SphericalDesigns.Box954.Merge.W045
import SphericalDesigns.Box954.Merge.W046
import SphericalDesigns.Box954.Merge.W047
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch5:Array RawRow:=#[⟨x40,y40,nn40,ns40,resultsR040⟩,⟨x41,y41,nn41,ns41,resultsR041⟩,⟨x42,y42,nn42,ns42,resultsR042⟩,⟨x43,y43,nn43,ns43,resultsR043⟩,⟨x44,y44,nn44,ns44,resultsR044⟩,⟨x45,y45,nn45,ns45,resultsR045⟩,⟨x46,y46,nn46,ns46,resultsR046⟩,⟨x47,y47,nn47,ns47,resultsR047⟩]
theorem n40:Numeric 40 bunch5[0]!:=⟨check_40,resid_40,⟨Links.weight_40,Links.pos_40⟩,products40⟩
theorem n41:Numeric 41 bunch5[1]!:=⟨check_41,resid_41,⟨Links.weight_41,Links.pos_41⟩,products41⟩
theorem n42:Numeric 42 bunch5[2]!:=⟨check_42,resid_42,⟨Links.weight_42,Links.pos_42⟩,products42⟩
theorem n43:Numeric 43 bunch5[3]!:=⟨check_43,resid_43,⟨Links.weight_43,Links.pos_43⟩,products43⟩
theorem n44:Numeric 44 bunch5[4]!:=⟨check_44,resid_44,⟨Links.weight_44,Links.pos_44⟩,products44⟩
theorem n45:Numeric 45 bunch5[5]!:=⟨check_45,resid_45,⟨Links.weight_45,Links.pos_45⟩,products45⟩
theorem n46:Numeric 46 bunch5[6]!:=⟨check_46,resid_46,⟨Links.weight_46,Links.pos_46⟩,products46⟩
theorem n47:Numeric 47 bunch5[7]!:=⟨check_47,resid_47,⟨Links.weight_47,Links.pos_47⟩,products47⟩
theorem bunch5_ok(i:Fin 8):Numeric (40+i.val) bunch5[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n40
 by_cases h1:i.val=1
 · rw[h1];exact n41
 by_cases h2:i.val=2
 · rw[h2];exact n42
 by_cases h3:i.val=3
 · rw[h3];exact n43
 by_cases h4:i.val=4
 · rw[h4];exact n44
 by_cases h5:i.val=5
 · rw[h5];exact n45
 by_cases h6:i.val=6
 · rw[h6];exact n46
 have h:i.val=7:=by omega
 rw[h];exact n47

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
