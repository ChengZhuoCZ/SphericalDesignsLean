import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C104
import SphericalDesigns.Box954.Dual.C105
import SphericalDesigns.Box954.Dual.C106
import SphericalDesigns.Box954.Dual.C107
import SphericalDesigns.Box954.Dual.C108
import SphericalDesigns.Box954.Dual.C109
import SphericalDesigns.Box954.Dual.C110
import SphericalDesigns.Box954.Dual.C111
import SphericalDesigns.Box954.Merge.W104
import SphericalDesigns.Box954.Merge.W105
import SphericalDesigns.Box954.Merge.W106
import SphericalDesigns.Box954.Merge.W107
import SphericalDesigns.Box954.Merge.W108
import SphericalDesigns.Box954.Merge.W109
import SphericalDesigns.Box954.Merge.W110
import SphericalDesigns.Box954.Merge.W111
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch13:Array RawRow:=#[⟨x104,y104,nn104,ns104,resultsR104⟩,⟨x105,y105,nn105,ns105,resultsR105⟩,⟨x106,y106,nn106,ns106,resultsR106⟩,⟨x107,y107,nn107,ns107,resultsR107⟩,⟨x108,y108,nn108,ns108,resultsR108⟩,⟨x109,y109,nn109,ns109,resultsR109⟩,⟨x110,y110,nn110,ns110,resultsR110⟩,⟨x111,y111,nn111,ns111,resultsR111⟩]
theorem n104:Numeric 104 bunch13[0]!:=⟨check_104,resid_104,⟨Links.weight_104,Links.pos_104⟩,products104⟩
theorem n105:Numeric 105 bunch13[1]!:=⟨check_105,resid_105,⟨Links.weight_105,Links.pos_105⟩,products105⟩
theorem n106:Numeric 106 bunch13[2]!:=⟨check_106,resid_106,⟨Links.weight_106,Links.pos_106⟩,products106⟩
theorem n107:Numeric 107 bunch13[3]!:=⟨check_107,resid_107,⟨Links.weight_107,Links.pos_107⟩,products107⟩
theorem n108:Numeric 108 bunch13[4]!:=⟨check_108,resid_108,⟨Links.weight_108,Links.pos_108⟩,products108⟩
theorem n109:Numeric 109 bunch13[5]!:=⟨check_109,resid_109,⟨Links.weight_109,Links.pos_109⟩,products109⟩
theorem n110:Numeric 110 bunch13[6]!:=⟨check_110,resid_110,⟨Links.weight_110,Links.pos_110⟩,products110⟩
theorem n111:Numeric 111 bunch13[7]!:=⟨check_111,resid_111,⟨Links.weight_111,Links.pos_111⟩,products111⟩
theorem bunch13_ok(i:Fin 8):Numeric (104+i.val) bunch13[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n104
 by_cases h1:i.val=1
 · rw[h1];exact n105
 by_cases h2:i.val=2
 · rw[h2];exact n106
 by_cases h3:i.val=3
 · rw[h3];exact n107
 by_cases h4:i.val=4
 · rw[h4];exact n108
 by_cases h5:i.val=5
 · rw[h5];exact n109
 by_cases h6:i.val=6
 · rw[h6];exact n110
 have h:i.val=7:=by omega
 rw[h];exact n111

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
