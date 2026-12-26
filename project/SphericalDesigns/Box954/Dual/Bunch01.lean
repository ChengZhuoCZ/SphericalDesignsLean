import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C008
import SphericalDesigns.Box954.Dual.C009
import SphericalDesigns.Box954.Dual.C010
import SphericalDesigns.Box954.Dual.C011
import SphericalDesigns.Box954.Dual.C012
import SphericalDesigns.Box954.Dual.C013
import SphericalDesigns.Box954.Dual.C014
import SphericalDesigns.Box954.Dual.C015
import SphericalDesigns.Box954.Merge.W008
import SphericalDesigns.Box954.Merge.W009
import SphericalDesigns.Box954.Merge.W010
import SphericalDesigns.Box954.Merge.W011
import SphericalDesigns.Box954.Merge.W012
import SphericalDesigns.Box954.Merge.W013
import SphericalDesigns.Box954.Merge.W014
import SphericalDesigns.Box954.Merge.W015
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch1:Array RawRow:=#[⟨x8,y8,nn8,ns8,resultsR008⟩,⟨x9,y9,nn9,ns9,resultsR009⟩,⟨x10,y10,nn10,ns10,resultsR010⟩,⟨x11,y11,nn11,ns11,resultsR011⟩,⟨x12,y12,nn12,ns12,resultsR012⟩,⟨x13,y13,nn13,ns13,resultsR013⟩,⟨x14,y14,nn14,ns14,resultsR014⟩,⟨x15,y15,nn15,ns15,resultsR015⟩]
theorem n8:Numeric 8 bunch1[0]!:=⟨check_8,resid_8,⟨Links.weight_8,Links.pos_8⟩,products8⟩
theorem n9:Numeric 9 bunch1[1]!:=⟨check_9,resid_9,⟨Links.weight_9,Links.pos_9⟩,products9⟩
theorem n10:Numeric 10 bunch1[2]!:=⟨check_10,resid_10,⟨Links.weight_10,Links.pos_10⟩,products10⟩
theorem n11:Numeric 11 bunch1[3]!:=⟨check_11,resid_11,⟨Links.weight_11,Links.pos_11⟩,products11⟩
theorem n12:Numeric 12 bunch1[4]!:=⟨check_12,resid_12,⟨Links.weight_12,Links.pos_12⟩,products12⟩
theorem n13:Numeric 13 bunch1[5]!:=⟨check_13,resid_13,⟨Links.weight_13,Links.pos_13⟩,products13⟩
theorem n14:Numeric 14 bunch1[6]!:=⟨check_14,resid_14,⟨Links.weight_14,Links.pos_14⟩,products14⟩
theorem n15:Numeric 15 bunch1[7]!:=⟨check_15,resid_15,⟨Links.weight_15,Links.pos_15⟩,products15⟩
theorem bunch1_ok(i:Fin 8):Numeric (8+i.val) bunch1[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n8
 by_cases h1:i.val=1
 · rw[h1];exact n9
 by_cases h2:i.val=2
 · rw[h2];exact n10
 by_cases h3:i.val=3
 · rw[h3];exact n11
 by_cases h4:i.val=4
 · rw[h4];exact n12
 by_cases h5:i.val=5
 · rw[h5];exact n13
 by_cases h6:i.val=6
 · rw[h6];exact n14
 have h:i.val=7:=by omega
 rw[h];exact n15

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
