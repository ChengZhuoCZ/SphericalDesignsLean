import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C112
import SphericalDesigns.Box954.Dual.C113
import SphericalDesigns.Box954.Dual.C114
import SphericalDesigns.Box954.Dual.C115
import SphericalDesigns.Box954.Merge.W112
import SphericalDesigns.Box954.Merge.W113
import SphericalDesigns.Box954.Merge.W114
import SphericalDesigns.Box954.Merge.W115
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch14:Array RawRow:=#[⟨x112,y112,nn112,ns112,resultsR112⟩,⟨x113,y113,nn113,ns113,resultsR113⟩,⟨x114,y114,nn114,ns114,resultsR114⟩,⟨x115,y115,nn115,ns115,resultsR115⟩]
theorem n112:Numeric 112 bunch14[0]!:=⟨check_112,resid_112,⟨Links.weight_112,Links.pos_112⟩,products112⟩
theorem n113:Numeric 113 bunch14[1]!:=⟨check_113,resid_113,⟨Links.weight_113,Links.pos_113⟩,products113⟩
theorem n114:Numeric 114 bunch14[2]!:=⟨check_114,resid_114,⟨Links.weight_114,Links.pos_114⟩,products114⟩
theorem n115:Numeric 115 bunch14[3]!:=⟨check_115,resid_115,⟨Links.weight_115,Links.pos_115⟩,products115⟩
theorem bunch14_ok(i:Fin 4):Numeric (112+i.val) bunch14[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n112
 by_cases h1:i.val=1
 · rw[h1];exact n113
 by_cases h2:i.val=2
 · rw[h2];exact n114
 have h:i.val=3:=by omega
 rw[h];exact n115

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
