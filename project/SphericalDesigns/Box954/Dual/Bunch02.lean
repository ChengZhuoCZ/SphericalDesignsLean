import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C016
import SphericalDesigns.Box954.Dual.C017
import SphericalDesigns.Box954.Dual.C018
import SphericalDesigns.Box954.Dual.C019
import SphericalDesigns.Box954.Dual.C020
import SphericalDesigns.Box954.Dual.C021
import SphericalDesigns.Box954.Dual.C022
import SphericalDesigns.Box954.Dual.C023
import SphericalDesigns.Box954.Merge.W016
import SphericalDesigns.Box954.Merge.W017
import SphericalDesigns.Box954.Merge.W018
import SphericalDesigns.Box954.Merge.W019
import SphericalDesigns.Box954.Merge.W020
import SphericalDesigns.Box954.Merge.W021
import SphericalDesigns.Box954.Merge.W022
import SphericalDesigns.Box954.Merge.W023
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch2:Array RawRow:=#[⟨x16,y16,nn16,ns16,resultsR016⟩,⟨x17,y17,nn17,ns17,resultsR017⟩,⟨x18,y18,nn18,ns18,resultsR018⟩,⟨x19,y19,nn19,ns19,resultsR019⟩,⟨x20,y20,nn20,ns20,resultsR020⟩,⟨x21,y21,nn21,ns21,resultsR021⟩,⟨x22,y22,nn22,ns22,resultsR022⟩,⟨x23,y23,nn23,ns23,resultsR023⟩]
theorem n16:Numeric 16 bunch2[0]!:=⟨check_16,resid_16,⟨Links.weight_16,Links.pos_16⟩,products16⟩
theorem n17:Numeric 17 bunch2[1]!:=⟨check_17,resid_17,⟨Links.weight_17,Links.pos_17⟩,products17⟩
theorem n18:Numeric 18 bunch2[2]!:=⟨check_18,resid_18,⟨Links.weight_18,Links.pos_18⟩,products18⟩
theorem n19:Numeric 19 bunch2[3]!:=⟨check_19,resid_19,⟨Links.weight_19,Links.pos_19⟩,products19⟩
theorem n20:Numeric 20 bunch2[4]!:=⟨check_20,resid_20,⟨Links.weight_20,Links.pos_20⟩,products20⟩
theorem n21:Numeric 21 bunch2[5]!:=⟨check_21,resid_21,⟨Links.weight_21,Links.pos_21⟩,products21⟩
theorem n22:Numeric 22 bunch2[6]!:=⟨check_22,resid_22,⟨Links.weight_22,Links.pos_22⟩,products22⟩
theorem n23:Numeric 23 bunch2[7]!:=⟨check_23,resid_23,⟨Links.weight_23,Links.pos_23⟩,products23⟩
theorem bunch2_ok(i:Fin 8):Numeric (16+i.val) bunch2[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n16
 by_cases h1:i.val=1
 · rw[h1];exact n17
 by_cases h2:i.val=2
 · rw[h2];exact n18
 by_cases h3:i.val=3
 · rw[h3];exact n19
 by_cases h4:i.val=4
 · rw[h4];exact n20
 by_cases h5:i.val=5
 · rw[h5];exact n21
 by_cases h6:i.val=6
 · rw[h6];exact n22
 have h:i.val=7:=by omega
 rw[h];exact n23

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
