import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C096
import SphericalDesigns.Box954.Dual.C097
import SphericalDesigns.Box954.Dual.C098
import SphericalDesigns.Box954.Dual.C099
import SphericalDesigns.Box954.Dual.C100
import SphericalDesigns.Box954.Dual.C101
import SphericalDesigns.Box954.Dual.C102
import SphericalDesigns.Box954.Dual.C103
import SphericalDesigns.Box954.Merge.W096
import SphericalDesigns.Box954.Merge.W097
import SphericalDesigns.Box954.Merge.W098
import SphericalDesigns.Box954.Merge.W099
import SphericalDesigns.Box954.Merge.W100
import SphericalDesigns.Box954.Merge.W101
import SphericalDesigns.Box954.Merge.W102
import SphericalDesigns.Box954.Merge.W103
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch12:Array RawRow:=#[⟨x96,y96,nn96,ns96,resultsR096⟩,⟨x97,y97,nn97,ns97,resultsR097⟩,⟨x98,y98,nn98,ns98,resultsR098⟩,⟨x99,y99,nn99,ns99,resultsR099⟩,⟨x100,y100,nn100,ns100,resultsR100⟩,⟨x101,y101,nn101,ns101,resultsR101⟩,⟨x102,y102,nn102,ns102,resultsR102⟩,⟨x103,y103,nn103,ns103,resultsR103⟩]
theorem n96:Numeric 96 bunch12[0]!:=⟨check_96,resid_96,⟨Links.weight_96,Links.pos_96⟩,products96⟩
theorem n97:Numeric 97 bunch12[1]!:=⟨check_97,resid_97,⟨Links.weight_97,Links.pos_97⟩,products97⟩
theorem n98:Numeric 98 bunch12[2]!:=⟨check_98,resid_98,⟨Links.weight_98,Links.pos_98⟩,products98⟩
theorem n99:Numeric 99 bunch12[3]!:=⟨check_99,resid_99,⟨Links.weight_99,Links.pos_99⟩,products99⟩
theorem n100:Numeric 100 bunch12[4]!:=⟨check_100,resid_100,⟨Links.weight_100,Links.pos_100⟩,products100⟩
theorem n101:Numeric 101 bunch12[5]!:=⟨check_101,resid_101,⟨Links.weight_101,Links.pos_101⟩,products101⟩
theorem n102:Numeric 102 bunch12[6]!:=⟨check_102,resid_102,⟨Links.weight_102,Links.pos_102⟩,products102⟩
theorem n103:Numeric 103 bunch12[7]!:=⟨check_103,resid_103,⟨Links.weight_103,Links.pos_103⟩,products103⟩
theorem bunch12_ok(i:Fin 8):Numeric (96+i.val) bunch12[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n96
 by_cases h1:i.val=1
 · rw[h1];exact n97
 by_cases h2:i.val=2
 · rw[h2];exact n98
 by_cases h3:i.val=3
 · rw[h3];exact n99
 by_cases h4:i.val=4
 · rw[h4];exact n100
 by_cases h5:i.val=5
 · rw[h5];exact n101
 by_cases h6:i.val=6
 · rw[h6];exact n102
 have h:i.val=7:=by omega
 rw[h];exact n103

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
