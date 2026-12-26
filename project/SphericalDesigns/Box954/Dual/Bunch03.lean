import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C024
import SphericalDesigns.Box954.Dual.C025
import SphericalDesigns.Box954.Dual.C026
import SphericalDesigns.Box954.Dual.C027
import SphericalDesigns.Box954.Dual.C028
import SphericalDesigns.Box954.Dual.C029
import SphericalDesigns.Box954.Dual.C030
import SphericalDesigns.Box954.Dual.C031
import SphericalDesigns.Box954.Merge.W024
import SphericalDesigns.Box954.Merge.W025
import SphericalDesigns.Box954.Merge.W026
import SphericalDesigns.Box954.Merge.W027
import SphericalDesigns.Box954.Merge.W028
import SphericalDesigns.Box954.Merge.W029
import SphericalDesigns.Box954.Merge.W030
import SphericalDesigns.Box954.Merge.W031
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch3:Array RawRow:=#[⟨x24,y24,nn24,ns24,resultsR024⟩,⟨x25,y25,nn25,ns25,resultsR025⟩,⟨x26,y26,nn26,ns26,resultsR026⟩,⟨x27,y27,nn27,ns27,resultsR027⟩,⟨x28,y28,nn28,ns28,resultsR028⟩,⟨x29,y29,nn29,ns29,resultsR029⟩,⟨x30,y30,nn30,ns30,resultsR030⟩,⟨x31,y31,nn31,ns31,resultsR031⟩]
theorem n24:Numeric 24 bunch3[0]!:=⟨check_24,resid_24,⟨Links.weight_24,Links.pos_24⟩,products24⟩
theorem n25:Numeric 25 bunch3[1]!:=⟨check_25,resid_25,⟨Links.weight_25,Links.pos_25⟩,products25⟩
theorem n26:Numeric 26 bunch3[2]!:=⟨check_26,resid_26,⟨Links.weight_26,Links.pos_26⟩,products26⟩
theorem n27:Numeric 27 bunch3[3]!:=⟨check_27,resid_27,⟨Links.weight_27,Links.pos_27⟩,products27⟩
theorem n28:Numeric 28 bunch3[4]!:=⟨check_28,resid_28,⟨Links.weight_28,Links.pos_28⟩,products28⟩
theorem n29:Numeric 29 bunch3[5]!:=⟨check_29,resid_29,⟨Links.weight_29,Links.pos_29⟩,products29⟩
theorem n30:Numeric 30 bunch3[6]!:=⟨check_30,resid_30,⟨Links.weight_30,Links.pos_30⟩,products30⟩
theorem n31:Numeric 31 bunch3[7]!:=⟨check_31,resid_31,⟨Links.weight_31,Links.pos_31⟩,products31⟩
theorem bunch3_ok(i:Fin 8):Numeric (24+i.val) bunch3[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n24
 by_cases h1:i.val=1
 · rw[h1];exact n25
 by_cases h2:i.val=2
 · rw[h2];exact n26
 by_cases h3:i.val=3
 · rw[h3];exact n27
 by_cases h4:i.val=4
 · rw[h4];exact n28
 by_cases h5:i.val=5
 · rw[h5];exact n29
 by_cases h6:i.val=6
 · rw[h6];exact n30
 have h:i.val=7:=by omega
 rw[h];exact n31

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
