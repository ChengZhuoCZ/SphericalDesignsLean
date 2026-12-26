import SphericalDesigns.Box954.PhysicalFar
import SphericalDesigns.Box954.Tail
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Complex BoxFFT Kernel Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954.SourceSolve
noncomputable section
set_option maxHeartbeats 1300000
namespace AtSite
variable (P:(j:Fin 504)→AtSite j)
def fullWord (n:ℕ)(j:Fin 504):ℂ:=
 let w:ℝ:=(P j).base n+(P j).moved n
 ((if 252≤j.val then (-1:ℝ)^n*w else w):ℝ)
/-- 1009-periodic physical source, vanishing on every exterior label.
It is NOT the zero extension of physical nodes to all of ℤ. -/
def wrapped (n:ℕ)(j:ℤ):ℂ:=
 if h : (j%1009).toNat<504 then fullWord P n ⟨(j%1009).toNat,h⟩ else 0
lemma full_abs(n:ℕ)(j:Fin 504):‖fullWord P n j‖=|(P j).base n+(P j).moved n|:=by
 unfold fullWord;dsimp only;rw[Complex.norm_real,Real.norm_eq_abs]
 split_ifs <;>simp[abs_pow,abs_mul]
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
