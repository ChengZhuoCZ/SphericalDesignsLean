import SphericalDesigns.Box954.Merge.W037
import SphericalDesigns.Adjoint954.R037
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.Near.T037
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954 SourceSolve DualTable ExactWordConvolution Joint954 NearPartial
set_option maxHeartbeats 1650000
set_option maxRecDepth 65536
theorem real_row_37(n:Fin 15)(j:ℕ):
 termQ 0 37 (muls[37]!) z37 j n.val =
 (2^20*extterm true n ((37:ℤ)-(j:ℤ))-muR037*extterm false n (-(j:ℤ)))*10^12+
 2^20*∑v∈Finset.range 250,WR037.w v*extterm (sel v) n (-1-(v%125:ℕ)-(j:ℤ)):=by
 have p:=products37 n
 have mu:muls[37]!=muR037:=by decide +kernel
 rw[mu];exact joint_row_table WR037 true n 37 muR037 z37 j (checkR037 true) p.1 p.2
theorem weight_exact_37:(((List.range 250).map (fun j=>(WR037.w j).natAbs)).sum:Int)=wnum[37]!:=by
 have ew(j:ℕ):WR037.w j=Joint954.dig (if j<125 then x37 else y37) (j%125):=by
   rw[Joint954.dig_eq];unfold AWitness.w AWitness.input sel;split <;>rfl
 simp only[ew,weight_37,Int.toNat_of_nonneg (pos_37)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
