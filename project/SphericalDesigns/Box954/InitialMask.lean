import SphericalDesigns.Box954.Masks.Verified
import SphericalDesigns.Box954.SourceFourier
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem actual_sizes(j:Fin 504):valid (firstSize j)=true ∧ valid (secondSize j)=true:=rawOK j
theorem absence {n m:ℕ}(v:valid n=true)(lo:0<m)(hi:m≤953)(a:active m=false):
 n=0 ∨ ¬n∣m:=by
 by_cases z:n=0
 · exact Or.inl z
 right;intro e
 have hn:n≤953:=(Nat.le_of_dvd lo e).trans hi
 have mem:n∈sizes:=by simpa [valid,z,Nat.not_lt.mpr hn] using v
 have ok:active m=true:=List.any_eq_true.mpr ⟨n,mem,decide_eq_true e⟩
 simp_all
theorem residual_zero (q:chartCell){m:ℕ}(lo:0<m)(hi:m≤953)(a:active m=false)(k:ℕ):
 (∑i:CloudVertex,measuredMode m k (seed954 (globalOffset q) i))=0:=by
 rw[original_seed_alias];apply sum_eq_zero;intro j _
 have both(n:ℕ)(h:valid n=true)(θ b:ℝ):sparseSource n m k θ b=0:=by
  rcases absence h lo hi a with hz|hd
  · simp[sparseSource,hz]
  · simp[sparseSource,hd]
 rw[both _ (actual_sizes j).1,both _ (actual_sizes j).2,zero_add]
theorem signed_active_count : ([activeCount 1 16,activeCount 17 16,activeCount 33 16,activeCount 49 16,activeCount 65 16,activeCount 81 16,activeCount 97 16,activeCount 113 16,activeCount 129 16,activeCount 145 16,activeCount 161 16,activeCount 177 16,activeCount 193 16,activeCount 209 16,activeCount 225 16,activeCount 241 16,activeCount 257 16,activeCount 273 16,activeCount 289 16,activeCount 305 16,activeCount 321 16,activeCount 337 16,activeCount 353 16,activeCount 369 16,activeCount 385 16,activeCount 401 16,activeCount 417 16,activeCount 433 16,activeCount 449 16,activeCount 465 16,activeCount 481 16,activeCount 497 16,activeCount 513 16,activeCount 529 16,activeCount 545 16,activeCount 561 16,activeCount 577 16,activeCount 593 16,activeCount 609 16,activeCount 625 16,activeCount 641 16,activeCount 657 16,activeCount 673 16,activeCount 689 16,activeCount 705 16,activeCount 721 16,activeCount 737 16,activeCount 753 16,activeCount 769 16,activeCount 785 16,activeCount 801 16,activeCount 817 16,activeCount 833 16,activeCount 849 16,activeCount 865 16,activeCount 881 16,activeCount 897 16,activeCount 913 16,activeCount 929 16,activeCount 945 9]:List Nat).sum=367:=by rw[counts];decide
#print axioms signed_active_count
#print axioms residual_zero
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
