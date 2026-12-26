import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C032
import SphericalDesigns.Box954.Dual.C033
import SphericalDesigns.Box954.Dual.C034
import SphericalDesigns.Box954.Dual.C035
import SphericalDesigns.Box954.Dual.C036
import SphericalDesigns.Box954.Dual.C037
import SphericalDesigns.Box954.Dual.C038
import SphericalDesigns.Box954.Dual.C039
import SphericalDesigns.Box954.Merge.W032
import SphericalDesigns.Box954.Merge.W033
import SphericalDesigns.Box954.Merge.W034
import SphericalDesigns.Box954.Merge.W035
import SphericalDesigns.Box954.Merge.W036
import SphericalDesigns.Box954.Merge.W037
import SphericalDesigns.Box954.Merge.W038
import SphericalDesigns.Box954.Merge.W039
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch4:Array RawRow:=#[⟨x32,y32,nn32,ns32,resultsR032⟩,⟨x33,y33,nn33,ns33,resultsR033⟩,⟨x34,y34,nn34,ns34,resultsR034⟩,⟨x35,y35,nn35,ns35,resultsR035⟩,⟨x36,y36,nn36,ns36,resultsR036⟩,⟨x37,y37,nn37,ns37,resultsR037⟩,⟨x38,y38,nn38,ns38,resultsR038⟩,⟨x39,y39,nn39,ns39,resultsR039⟩]
theorem n32:Numeric 32 bunch4[0]!:=⟨check_32,resid_32,⟨Links.weight_32,Links.pos_32⟩,products32⟩
theorem n33:Numeric 33 bunch4[1]!:=⟨check_33,resid_33,⟨Links.weight_33,Links.pos_33⟩,products33⟩
theorem n34:Numeric 34 bunch4[2]!:=⟨check_34,resid_34,⟨Links.weight_34,Links.pos_34⟩,products34⟩
theorem n35:Numeric 35 bunch4[3]!:=⟨check_35,resid_35,⟨Links.weight_35,Links.pos_35⟩,products35⟩
theorem n36:Numeric 36 bunch4[4]!:=⟨check_36,resid_36,⟨Links.weight_36,Links.pos_36⟩,products36⟩
theorem n37:Numeric 37 bunch4[5]!:=⟨check_37,resid_37,⟨Links.weight_37,Links.pos_37⟩,products37⟩
theorem n38:Numeric 38 bunch4[6]!:=⟨check_38,resid_38,⟨Links.weight_38,Links.pos_38⟩,products38⟩
theorem n39:Numeric 39 bunch4[7]!:=⟨check_39,resid_39,⟨Links.weight_39,Links.pos_39⟩,products39⟩
theorem bunch4_ok(i:Fin 8):Numeric (32+i.val) bunch4[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n32
 by_cases h1:i.val=1
 · rw[h1];exact n33
 by_cases h2:i.val=2
 · rw[h2];exact n34
 by_cases h3:i.val=3
 · rw[h3];exact n35
 by_cases h4:i.val=4
 · rw[h4];exact n36
 by_cases h5:i.val=5
 · rw[h5];exact n37
 by_cases h6:i.val=6
 · rw[h6];exact n38
 have h:i.val=7:=by omega
 rw[h];exact n39

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
