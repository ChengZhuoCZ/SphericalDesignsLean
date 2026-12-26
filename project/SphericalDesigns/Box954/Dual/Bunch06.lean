import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C048
import SphericalDesigns.Box954.Dual.C049
import SphericalDesigns.Box954.Dual.C050
import SphericalDesigns.Box954.Dual.C051
import SphericalDesigns.Box954.Dual.C052
import SphericalDesigns.Box954.Dual.C053
import SphericalDesigns.Box954.Dual.C054
import SphericalDesigns.Box954.Dual.C055
import SphericalDesigns.Box954.Merge.W048
import SphericalDesigns.Box954.Merge.W049
import SphericalDesigns.Box954.Merge.W050
import SphericalDesigns.Box954.Merge.W051
import SphericalDesigns.Box954.Merge.W052
import SphericalDesigns.Box954.Merge.W053
import SphericalDesigns.Box954.Merge.W054
import SphericalDesigns.Box954.Merge.W055
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch6:Array RawRow:=#[⟨x48,y48,nn48,ns48,resultsR048⟩,⟨x49,y49,nn49,ns49,resultsR049⟩,⟨x50,y50,nn50,ns50,resultsR050⟩,⟨x51,y51,nn51,ns51,resultsR051⟩,⟨x52,y52,nn52,ns52,resultsR052⟩,⟨x53,y53,nn53,ns53,resultsR053⟩,⟨x54,y54,nn54,ns54,resultsR054⟩,⟨x55,y55,nn55,ns55,resultsR055⟩]
theorem n48:Numeric 48 bunch6[0]!:=⟨check_48,resid_48,⟨Links.weight_48,Links.pos_48⟩,products48⟩
theorem n49:Numeric 49 bunch6[1]!:=⟨check_49,resid_49,⟨Links.weight_49,Links.pos_49⟩,products49⟩
theorem n50:Numeric 50 bunch6[2]!:=⟨check_50,resid_50,⟨Links.weight_50,Links.pos_50⟩,products50⟩
theorem n51:Numeric 51 bunch6[3]!:=⟨check_51,resid_51,⟨Links.weight_51,Links.pos_51⟩,products51⟩
theorem n52:Numeric 52 bunch6[4]!:=⟨check_52,resid_52,⟨Links.weight_52,Links.pos_52⟩,products52⟩
theorem n53:Numeric 53 bunch6[5]!:=⟨check_53,resid_53,⟨Links.weight_53,Links.pos_53⟩,products53⟩
theorem n54:Numeric 54 bunch6[6]!:=⟨check_54,resid_54,⟨Links.weight_54,Links.pos_54⟩,products54⟩
theorem n55:Numeric 55 bunch6[7]!:=⟨check_55,resid_55,⟨Links.weight_55,Links.pos_55⟩,products55⟩
theorem bunch6_ok(i:Fin 8):Numeric (48+i.val) bunch6[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n48
 by_cases h1:i.val=1
 · rw[h1];exact n49
 by_cases h2:i.val=2
 · rw[h2];exact n50
 by_cases h3:i.val=3
 · rw[h3];exact n51
 by_cases h4:i.val=4
 · rw[h4];exact n52
 by_cases h5:i.val=5
 · rw[h5];exact n53
 by_cases h6:i.val=6
 · rw[h6];exact n54
 have h:i.val=7:=by omega
 rw[h];exact n55

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
