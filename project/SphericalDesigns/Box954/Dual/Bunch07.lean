import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C056
import SphericalDesigns.Box954.Dual.C057
import SphericalDesigns.Box954.Dual.C058
import SphericalDesigns.Box954.Dual.C059
import SphericalDesigns.Box954.Dual.C060
import SphericalDesigns.Box954.Dual.C061
import SphericalDesigns.Box954.Dual.C062
import SphericalDesigns.Box954.Dual.C063
import SphericalDesigns.Box954.Merge.W056
import SphericalDesigns.Box954.Merge.W057
import SphericalDesigns.Box954.Merge.W058
import SphericalDesigns.Box954.Merge.W059
import SphericalDesigns.Box954.Merge.W060
import SphericalDesigns.Box954.Merge.W061
import SphericalDesigns.Box954.Merge.W062
import SphericalDesigns.Box954.Merge.W063
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch7:Array RawRow:=#[⟨x56,y56,nn56,ns56,resultsR056⟩,⟨x57,y57,nn57,ns57,resultsR057⟩,⟨x58,y58,nn58,ns58,resultsR058⟩,⟨x59,y59,nn59,ns59,resultsR059⟩,⟨x60,y60,nn60,ns60,resultsR060⟩,⟨x61,y61,nn61,ns61,resultsR061⟩,⟨x62,y62,nn62,ns62,resultsR062⟩,⟨x63,y63,nn63,ns63,resultsR063⟩]
theorem n56:Numeric 56 bunch7[0]!:=⟨check_56,resid_56,⟨Links.weight_56,Links.pos_56⟩,products56⟩
theorem n57:Numeric 57 bunch7[1]!:=⟨check_57,resid_57,⟨Links.weight_57,Links.pos_57⟩,products57⟩
theorem n58:Numeric 58 bunch7[2]!:=⟨check_58,resid_58,⟨Links.weight_58,Links.pos_58⟩,products58⟩
theorem n59:Numeric 59 bunch7[3]!:=⟨check_59,resid_59,⟨Links.weight_59,Links.pos_59⟩,products59⟩
theorem n60:Numeric 60 bunch7[4]!:=⟨check_60,resid_60,⟨Links.weight_60,Links.pos_60⟩,products60⟩
theorem n61:Numeric 61 bunch7[5]!:=⟨check_61,resid_61,⟨Links.weight_61,Links.pos_61⟩,products61⟩
theorem n62:Numeric 62 bunch7[6]!:=⟨check_62,resid_62,⟨Links.weight_62,Links.pos_62⟩,products62⟩
theorem n63:Numeric 63 bunch7[7]!:=⟨check_63,resid_63,⟨Links.weight_63,Links.pos_63⟩,products63⟩
theorem bunch7_ok(i:Fin 8):Numeric (56+i.val) bunch7[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n56
 by_cases h1:i.val=1
 · rw[h1];exact n57
 by_cases h2:i.val=2
 · rw[h2];exact n58
 by_cases h3:i.val=3
 · rw[h3];exact n59
 by_cases h4:i.val=4
 · rw[h4];exact n60
 by_cases h5:i.val=5
 · rw[h5];exact n61
 by_cases h6:i.val=6
 · rw[h6];exact n62
 have h:i.val=7:=by omega
 rw[h];exact n63

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
