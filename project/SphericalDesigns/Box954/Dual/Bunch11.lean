import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C088
import SphericalDesigns.Box954.Dual.C089
import SphericalDesigns.Box954.Dual.C090
import SphericalDesigns.Box954.Dual.C091
import SphericalDesigns.Box954.Dual.C092
import SphericalDesigns.Box954.Dual.C093
import SphericalDesigns.Box954.Dual.C094
import SphericalDesigns.Box954.Dual.C095
import SphericalDesigns.Box954.Merge.W088
import SphericalDesigns.Box954.Merge.W089
import SphericalDesigns.Box954.Merge.W090
import SphericalDesigns.Box954.Merge.W091
import SphericalDesigns.Box954.Merge.W092
import SphericalDesigns.Box954.Merge.W093
import SphericalDesigns.Box954.Merge.W094
import SphericalDesigns.Box954.Merge.W095
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch11:Array RawRow:=#[⟨x88,y88,nn88,ns88,resultsR088⟩,⟨x89,y89,nn89,ns89,resultsR089⟩,⟨x90,y90,nn90,ns90,resultsR090⟩,⟨x91,y91,nn91,ns91,resultsR091⟩,⟨x92,y92,nn92,ns92,resultsR092⟩,⟨x93,y93,nn93,ns93,resultsR093⟩,⟨x94,y94,nn94,ns94,resultsR094⟩,⟨x95,y95,nn95,ns95,resultsR095⟩]
theorem n88:Numeric 88 bunch11[0]!:=⟨check_88,resid_88,⟨Links.weight_88,Links.pos_88⟩,products88⟩
theorem n89:Numeric 89 bunch11[1]!:=⟨check_89,resid_89,⟨Links.weight_89,Links.pos_89⟩,products89⟩
theorem n90:Numeric 90 bunch11[2]!:=⟨check_90,resid_90,⟨Links.weight_90,Links.pos_90⟩,products90⟩
theorem n91:Numeric 91 bunch11[3]!:=⟨check_91,resid_91,⟨Links.weight_91,Links.pos_91⟩,products91⟩
theorem n92:Numeric 92 bunch11[4]!:=⟨check_92,resid_92,⟨Links.weight_92,Links.pos_92⟩,products92⟩
theorem n93:Numeric 93 bunch11[5]!:=⟨check_93,resid_93,⟨Links.weight_93,Links.pos_93⟩,products93⟩
theorem n94:Numeric 94 bunch11[6]!:=⟨check_94,resid_94,⟨Links.weight_94,Links.pos_94⟩,products94⟩
theorem n95:Numeric 95 bunch11[7]!:=⟨check_95,resid_95,⟨Links.weight_95,Links.pos_95⟩,products95⟩
theorem bunch11_ok(i:Fin 8):Numeric (88+i.val) bunch11[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n88
 by_cases h1:i.val=1
 · rw[h1];exact n89
 by_cases h2:i.val=2
 · rw[h2];exact n90
 by_cases h3:i.val=3
 · rw[h3];exact n91
 by_cases h4:i.val=4
 · rw[h4];exact n92
 by_cases h5:i.val=5
 · rw[h5];exact n93
 by_cases h6:i.val=6
 · rw[h6];exact n94
 have h:i.val=7:=by omega
 rw[h];exact n95

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
