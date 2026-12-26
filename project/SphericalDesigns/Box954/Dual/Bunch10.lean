import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C080
import SphericalDesigns.Box954.Dual.C081
import SphericalDesigns.Box954.Dual.C082
import SphericalDesigns.Box954.Dual.C083
import SphericalDesigns.Box954.Dual.C084
import SphericalDesigns.Box954.Dual.C085
import SphericalDesigns.Box954.Dual.C086
import SphericalDesigns.Box954.Dual.C087
import SphericalDesigns.Box954.Merge.W080
import SphericalDesigns.Box954.Merge.W081
import SphericalDesigns.Box954.Merge.W082
import SphericalDesigns.Box954.Merge.W083
import SphericalDesigns.Box954.Merge.W084
import SphericalDesigns.Box954.Merge.W085
import SphericalDesigns.Box954.Merge.W086
import SphericalDesigns.Box954.Merge.W087
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch10:Array RawRow:=#[⟨x80,y80,nn80,ns80,resultsR080⟩,⟨x81,y81,nn81,ns81,resultsR081⟩,⟨x82,y82,nn82,ns82,resultsR082⟩,⟨x83,y83,nn83,ns83,resultsR083⟩,⟨x84,y84,nn84,ns84,resultsR084⟩,⟨x85,y85,nn85,ns85,resultsR085⟩,⟨x86,y86,nn86,ns86,resultsR086⟩,⟨x87,y87,nn87,ns87,resultsR087⟩]
theorem n80:Numeric 80 bunch10[0]!:=⟨check_80,resid_80,⟨Links.weight_80,Links.pos_80⟩,products80⟩
theorem n81:Numeric 81 bunch10[1]!:=⟨check_81,resid_81,⟨Links.weight_81,Links.pos_81⟩,products81⟩
theorem n82:Numeric 82 bunch10[2]!:=⟨check_82,resid_82,⟨Links.weight_82,Links.pos_82⟩,products82⟩
theorem n83:Numeric 83 bunch10[3]!:=⟨check_83,resid_83,⟨Links.weight_83,Links.pos_83⟩,products83⟩
theorem n84:Numeric 84 bunch10[4]!:=⟨check_84,resid_84,⟨Links.weight_84,Links.pos_84⟩,products84⟩
theorem n85:Numeric 85 bunch10[5]!:=⟨check_85,resid_85,⟨Links.weight_85,Links.pos_85⟩,products85⟩
theorem n86:Numeric 86 bunch10[6]!:=⟨check_86,resid_86,⟨Links.weight_86,Links.pos_86⟩,products86⟩
theorem n87:Numeric 87 bunch10[7]!:=⟨check_87,resid_87,⟨Links.weight_87,Links.pos_87⟩,products87⟩
theorem bunch10_ok(i:Fin 8):Numeric (80+i.val) bunch10[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n80
 by_cases h1:i.val=1
 · rw[h1];exact n81
 by_cases h2:i.val=2
 · rw[h2];exact n82
 by_cases h3:i.val=3
 · rw[h3];exact n83
 by_cases h4:i.val=4
 · rw[h4];exact n84
 by_cases h5:i.val=5
 · rw[h5];exact n85
 by_cases h6:i.val=6
 · rw[h6];exact n86
 have h:i.val=7:=by omega
 rw[h];exact n87

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
