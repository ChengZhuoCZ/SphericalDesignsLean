import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C064
import SphericalDesigns.Box954.Dual.C065
import SphericalDesigns.Box954.Dual.C066
import SphericalDesigns.Box954.Dual.C067
import SphericalDesigns.Box954.Dual.C068
import SphericalDesigns.Box954.Dual.C069
import SphericalDesigns.Box954.Dual.C070
import SphericalDesigns.Box954.Dual.C071
import SphericalDesigns.Box954.Merge.W064
import SphericalDesigns.Box954.Merge.W065
import SphericalDesigns.Box954.Merge.W066
import SphericalDesigns.Box954.Merge.W067
import SphericalDesigns.Box954.Merge.W068
import SphericalDesigns.Box954.Merge.W069
import SphericalDesigns.Box954.Merge.W070
import SphericalDesigns.Box954.Merge.W071
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch8:Array RawRow:=#[⟨x64,y64,nn64,ns64,resultsR064⟩,⟨x65,y65,nn65,ns65,resultsR065⟩,⟨x66,y66,nn66,ns66,resultsR066⟩,⟨x67,y67,nn67,ns67,resultsR067⟩,⟨x68,y68,nn68,ns68,resultsR068⟩,⟨x69,y69,nn69,ns69,resultsR069⟩,⟨x70,y70,nn70,ns70,resultsR070⟩,⟨x71,y71,nn71,ns71,resultsR071⟩]
theorem n64:Numeric 64 bunch8[0]!:=⟨check_64,resid_64,⟨Links.weight_64,Links.pos_64⟩,products64⟩
theorem n65:Numeric 65 bunch8[1]!:=⟨check_65,resid_65,⟨Links.weight_65,Links.pos_65⟩,products65⟩
theorem n66:Numeric 66 bunch8[2]!:=⟨check_66,resid_66,⟨Links.weight_66,Links.pos_66⟩,products66⟩
theorem n67:Numeric 67 bunch8[3]!:=⟨check_67,resid_67,⟨Links.weight_67,Links.pos_67⟩,products67⟩
theorem n68:Numeric 68 bunch8[4]!:=⟨check_68,resid_68,⟨Links.weight_68,Links.pos_68⟩,products68⟩
theorem n69:Numeric 69 bunch8[5]!:=⟨check_69,resid_69,⟨Links.weight_69,Links.pos_69⟩,products69⟩
theorem n70:Numeric 70 bunch8[6]!:=⟨check_70,resid_70,⟨Links.weight_70,Links.pos_70⟩,products70⟩
theorem n71:Numeric 71 bunch8[7]!:=⟨check_71,resid_71,⟨Links.weight_71,Links.pos_71⟩,products71⟩
theorem bunch8_ok(i:Fin 8):Numeric (64+i.val) bunch8[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n64
 by_cases h1:i.val=1
 · rw[h1];exact n65
 by_cases h2:i.val=2
 · rw[h2];exact n66
 by_cases h3:i.val=3
 · rw[h3];exact n67
 by_cases h4:i.val=4
 · rw[h4];exact n68
 by_cases h5:i.val=5
 · rw[h5];exact n69
 by_cases h6:i.val=6
 · rw[h6];exact n70
 have h:i.val=7:=by omega
 rw[h];exact n71

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
