import SphericalDesigns.Box954.Merge.W068
import SphericalDesigns.Adjoint954.R068
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T068
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_68(n:Fin 15)(j:ℕ):
 termQ 1 10 (muls[68]!) z68 j n.val =
 (2^20*extterm false n ((10:ℤ)-(j:ℤ))-muR068*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR068.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products68 n
 have mu:muls[68]!=muR068:=by decide +kernel
 rw[mu];exact joint_row_table WR068 false n 10 muR068 z68 j (checkR068 true) p.1 p.2
theorem weight_exact_68:(((List.range 250).map (fun j=>(WR068.w j).natAbs)).sum:Int)=wnum[68]!:=by
 have ew(j:ℕ):WR068.w j=Joint954.dig (if j<125 then x68 else y68) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_68,Int.toNat_of_nonneg (pos_68)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
