import SphericalDesigns.Box954.Dual.RowType
import SphericalDesigns.Box954.Dual.C000
import SphericalDesigns.Box954.Dual.C001
import SphericalDesigns.Box954.Dual.C002
import SphericalDesigns.Box954.Dual.C003
import SphericalDesigns.Box954.Dual.C004
import SphericalDesigns.Box954.Dual.C005
import SphericalDesigns.Box954.Dual.C006
import SphericalDesigns.Box954.Dual.C007
import SphericalDesigns.Box954.Merge.W000
import SphericalDesigns.Box954.Merge.W001
import SphericalDesigns.Box954.Merge.W002
import SphericalDesigns.Box954.Merge.W003
import SphericalDesigns.Box954.Merge.W004
import SphericalDesigns.Box954.Merge.W005
import SphericalDesigns.Box954.Merge.W006
import SphericalDesigns.Box954.Merge.W007
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 2500000
def bunch0:Array RawRow:=#[⟨x0,y0,nn0,ns0,resultsR000⟩,⟨x1,y1,nn1,ns1,resultsR001⟩,⟨x2,y2,nn2,ns2,resultsR002⟩,⟨x3,y3,nn3,ns3,resultsR003⟩,⟨x4,y4,nn4,ns4,resultsR004⟩,⟨x5,y5,nn5,ns5,resultsR005⟩,⟨x6,y6,nn6,ns6,resultsR006⟩,⟨x7,y7,nn7,ns7,resultsR007⟩]
theorem n0:Numeric 0 bunch0[0]!:=⟨check_0,resid_0,⟨Links.weight_0,Links.pos_0⟩,products0⟩
theorem n1:Numeric 1 bunch0[1]!:=⟨check_1,resid_1,⟨Links.weight_1,Links.pos_1⟩,products1⟩
theorem n2:Numeric 2 bunch0[2]!:=⟨check_2,resid_2,⟨Links.weight_2,Links.pos_2⟩,products2⟩
theorem n3:Numeric 3 bunch0[3]!:=⟨check_3,resid_3,⟨Links.weight_3,Links.pos_3⟩,products3⟩
theorem n4:Numeric 4 bunch0[4]!:=⟨check_4,resid_4,⟨Links.weight_4,Links.pos_4⟩,products4⟩
theorem n5:Numeric 5 bunch0[5]!:=⟨check_5,resid_5,⟨Links.weight_5,Links.pos_5⟩,products5⟩
theorem n6:Numeric 6 bunch0[6]!:=⟨check_6,resid_6,⟨Links.weight_6,Links.pos_6⟩,products6⟩
theorem n7:Numeric 7 bunch0[7]!:=⟨check_7,resid_7,⟨Links.weight_7,Links.pos_7⟩,products7⟩
theorem bunch0_ok(i:Fin 8):Numeric (0+i.val) bunch0[i.val]!:=by
 by_cases h0:i.val=0
 · rw[h0];exact n0
 by_cases h1:i.val=1
 · rw[h1];exact n1
 by_cases h2:i.val=2
 · rw[h2];exact n2
 by_cases h3:i.val=3
 · rw[h3];exact n3
 by_cases h4:i.val=4
 · rw[h4];exact n4
 by_cases h5:i.val=5
 · rw[h5];exact n5
 by_cases h6:i.val=6
 · rw[h6];exact n6
 have h:i.val=7:=by omega
 rw[h];exact n7

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
