import SphericalDesigns.Box954.ReadPhysical
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Real Complex Finset Kernel Kernel.Characteristic.Direct954.SourceSolve
noncomputable section
set_option maxHeartbeats 950000
def fullNL(P:(j:Fin 504)→AtSite j)(s:Bool)(j:ZMod 1009):ℂ:=actualNL P s j.val
lemma all_read(P:(j:Fin 504)→AtSite j)(s:Bool)(b:ℤ)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 HasSum (fun n:ℕ=>read954 b (graph954 s n (wordZ P (n+1)))) (read954 b (fullNL P s)):=by
 unfold read954
 apply hasSum_sum;intro j _
 have z:=actual_all_graph P s (j.val:ℤ) total
 simpa only[Int.cast_natCast,ZMod.natCast_zmod_val,fullNL] using z.mul_left (chi954 b j)
/-- All-order nonlinear action and the true tangent motion: no per-test
choice of motion, and no truncation of the exponential. -/
theorem true_frequency_cancellation(q:chartCell)(V:(j:Fin 504)→LocalDirections j)
 (total:(∑j:Fin 504,(V j).energy)≤(85/1000:ℝ)^2){k:ℤ}(band:-953≤k∧k≤953):
 let u:ℝ:=(k:ℝ)/954
 let P:(j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
 (∑i:CloudVertex,exp (I*(u:ℂ)*((954*Real.arccos ((actualPoint q V i).val 2):ℝ):ℂ)))=
   (∑j:Fin 504,exp (I*(u:ℂ)*(chartBase j:ℂ))*physicalLinear (P j) u)-
    (I*(u:ℂ)*phase0 k)*linFrequency (1/2) u (read954 (center954 k) (fullNL P true))
      (read954 (center954 k) (fullNL P false)):=by
 let u:ℝ:=(k:ℝ)/954
 let P:(j:Fin 504)→AtSite j:=fun j=>canonSite q phaseA phaseB j (V j)
 have te:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2:=by simpa only[P,canonical_energy] using total
 let b:=center954 k
 have X:=all_read P true b te;have Y:=all_read P false b te
 let C:ℂ:=(Real.cos ((1/2)*u):ℂ)
 let S:ℂ:=I*(Real.sin ((1/2)*u):ℂ)/((1/2:ℝ):ℂ)
 have B:HasSum (fun n:ℕ=>source n u*read954 b (wordZ P (n+1)))
          (linFrequency (1/2) u (read954 b (fullNL P true)) (read954 b (fullNL P false))):=by
  apply ((X.mul_left C).add (Y.mul_left S)).congr_fun
  intro n;exact (nonlinearity_mode954 n (wordZ P (n+1)) band).symm
 have M:=entire_source q V band
 have Z:=B.mul_left (-(I*(u:ℂ)*phase0 k))
 have Z':HasSum (fun n:ℕ=>(I*(u:ℂ))^(n+1)*(phase0 k*read954 b (wordZ P (n+1))))
     (-(I*(u:ℂ)*phase0 k)*linFrequency (1/2) u (read954 b (fullNL P true)) (read954 b (fullNL P false))):=by
  apply Z.congr_fun;intro n;rw[source,pow_succ];ring
 have ans:=M.unique Z'
 dsimp only at ans ⊢
 dsimp only[P,u,b] at ans
 linear_combination ans
#print axioms true_frequency_cancellation
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
