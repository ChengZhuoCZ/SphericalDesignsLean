import SphericalDesigns.Polar954.G00
import SphericalDesigns.Polar954.G01
import SphericalDesigns.PolarSeedSymmetry
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
open SphereCert.Support BoxFFT Complex Real
set_option maxRecDepth 65536
def bucket2 : ℕ→Array (ℤ×ℤ)
| 0 => rows0
| 1 => rows1
| _=>#[]
def trace2 (j:ℕ):ℤ×ℤ:=(bucket2 (j/32))[j%32]!
theorem traces2 (j:ℕ)(hj:j<64):valid j (trace2 j)=true:=by
 have hq:j/32<2:=by omega
 generalize eq:j/32=q at hq
 interval_cases q
 · have hr:j%32<32:=by omega
   have ev:=good0 ⟨j%32,hr⟩
   change valid (0+j%32) rows0[j%32]! = true at ev
   rw[show 0+j%32=j by omega] at ev
   simpa only[trace2,eq,bucket2] using ev
 · have hr:j%32<32:=by omega
   have ev:=good1 ⟨j%32,hr⟩
   change valid (32+j%32) rows1[j%32]! = true at ev
   rw[show 32+j%32=j by omega] at ev
   simpa only[trace2,eq,bucket2] using ev
theorem signed_grid2 (j:ℤ)(hs: j.natAbs<64) :
 Holds B (if j<0 then conjugate (broadC (trace2 j.natAbs)) else broadC (trace2 j.natAbs)) (gRaw 954 ((1009/954:ℚ):ℝ) ((j:ℝ)/1024)):=by
 have t:=box_given (candidate j.natAbs (by omega) (trace2 j.natAbs) (traces2 _ hs))
 cases j with
 | ofNat p=>simpa[x] using t
 | negSucc p=>
   simp only[Int.natAbs_negSucc,Int.negSucc_lt_zero,ite_true]
   simp only[Int.natAbs_negSucc] at t
   have ht:=hcj t;rw[←reflected_raw] at ht
   convert ht using 2 <;> simp[x,Int.negSucc_eq] <;> ring
#print axioms signed_grid2
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
