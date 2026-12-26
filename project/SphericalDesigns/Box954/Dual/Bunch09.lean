import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C072
import SphericalDesigns.Box954.Dual.C073
import SphericalDesigns.Box954.Dual.C074
import SphericalDesigns.Box954.Dual.C075
import SphericalDesigns.Box954.Dual.C076
import SphericalDesigns.Box954.Dual.C077
import SphericalDesigns.Box954.Dual.C078
import SphericalDesigns.Box954.Dual.C079
import SphericalDesigns.Box954.Merge.W072
import SphericalDesigns.Box954.Merge.W073
import SphericalDesigns.Box954.Merge.W074
import SphericalDesigns.Box954.Merge.W075
import SphericalDesigns.Box954.Merge.W076
import SphericalDesigns.Box954.Merge.W077
import SphericalDesigns.Box954.Merge.W078
import SphericalDesigns.Box954.Merge.W079
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch9:Array RawRow:=#[⟨x72,y72,nn72,ns72,resultsR072⟩,⟨x73,y73,nn73,ns73,resultsR073⟩,⟨x74,y74,nn74,ns74,resultsR074⟩,⟨x75,y75,nn75,ns75,resultsR075⟩,⟨x76,y76,nn76,ns76,resultsR076⟩,⟨x77,y77,nn77,ns77,resultsR077⟩,⟨x78,y78,nn78,ns78,resultsR078⟩,⟨x79,y79,nn79,ns79,resultsR079⟩]
theorem n72:Numeric 72 bunch9[0]!:=⟨check_72,resid_72,⟨Links.weight_72,Links.pos_72⟩,products72⟩
theorem n73:Numeric 73 bunch9[1]!:=⟨check_73,resid_73,⟨Links.weight_73,Links.pos_73⟩,products73⟩
theorem n74:Numeric 74 bunch9[2]!:=⟨check_74,resid_74,⟨Links.weight_74,Links.pos_74⟩,products74⟩
theorem n75:Numeric 75 bunch9[3]!:=⟨check_75,resid_75,⟨Links.weight_75,Links.pos_75⟩,products75⟩
theorem n76:Numeric 76 bunch9[4]!:=⟨check_76,resid_76,⟨Links.weight_76,Links.pos_76⟩,products76⟩
theorem n77:Numeric 77 bunch9[5]!:=⟨check_77,resid_77,⟨Links.weight_77,Links.pos_77⟩,products77⟩
theorem n78:Numeric 78 bunch9[6]!:=⟨check_78,resid_78,⟨Links.weight_78,Links.pos_78⟩,products78⟩
theorem n79:Numeric 79 bunch9[7]!:=⟨check_79,resid_79,⟨Links.weight_79,Links.pos_79⟩,products79⟩
theorem bunch9_ok(i:Fin 8):Numeric (72+i.val) bunch9[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n72
 by_cases h1:i.val=1
 · rw[h1];exact n73
 by_cases h2:i.val=2
 · rw[h2];exact n74
 by_cases h3:i.val=3
 · rw[h3];exact n75
 by_cases h4:i.val=4
 · rw[h4];exact n76
 by_cases h5:i.val=5
 · rw[h5];exact n77
 by_cases h6:i.val=6
 · rw[h6];exact n78
 have h:i.val=7:=by omega
 rw[h];exact n79

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
