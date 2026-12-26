import SphericalDesigns.Box954.Merge.W052
import SphericalDesigns.Adjoint954.R052
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T052
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_52(n:Fin 15)(j:ℕ):
 termQ 0 52 (muls[52]!) z52 j n.val =
 (2^20*extterm true n ((52:ℤ)-(j:ℤ))-muR052*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR052.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products52 n
 have mu:muls[52]!=muR052:=by decide +kernel
 rw[mu];exact joint_row_table WR052 true n 52 muR052 z52 j (checkR052 true) p.1 p.2
theorem weight_exact_52:(((List.range 250).map (fun j=>(WR052.w j).natAbs)).sum:Int)=wnum[52]!:=by
 have ew(j:ℕ):WR052.w j=Joint954.dig (if j<125 then x52 else y52) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_52,Int.toNat_of_nonneg (pos_52)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
