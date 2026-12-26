import SphericalDesigns.Box954.Merge.W016
import SphericalDesigns.Adjoint954.R016
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T016
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_16(n:Fin 15)(j:ℕ):
 termQ 0 16 (muls[16]!) z16 j n.val =
 (2^20*extterm true n ((16:ℤ)-(j:ℤ))-muR016*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR016.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products16 n
 have mu:muls[16]!=muR016:=by decide +kernel
 rw[mu];exact joint_row_table WR016 true n 16 muR016 z16 j (checkR016 true) p.1 p.2
theorem weight_exact_16:(((List.range 250).map (fun j=>(WR016.w j).natAbs)).sum:Int)=wnum[16]!:=by
 have ew(j:ℕ):WR016.w j=Joint954.dig (if j<125 then x16 else y16) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_16,Int.toNat_of_nonneg (pos_16)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
