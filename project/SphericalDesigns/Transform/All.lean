import SphericalDesigns.Transform.Roots.W00
import SphericalDesigns.Transform.Roots.W01
import SphericalDesigns.Transform.Roots.W02
import SphericalDesigns.Transform.Roots.W03
import SphericalDesigns.Transform.Roots.W04
import SphericalDesigns.Transform.Roots.W05
import SphericalDesigns.Transform.Roots.W06
import SphericalDesigns.Transform.Roots.W07
import SphericalDesigns.Transform.Roots.W08
import SphericalDesigns.Transform.Roots.W09
import SphericalDesigns.Transform.Roots.W10
import SphericalDesigns.Transform.Roots.W11
import SphericalDesigns.Transform.Roots.W12
import SphericalDesigns.Transform.Roots.W13
import SphericalDesigns.Transform.Roots.W14
import SphericalDesigns.Transform.Roots.W15


namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem complete : Part 0 257 :=
  (append (append (append (append W00.good W01.good) (append W02.good W03.good)) (append (append W04.good W05.good) (append W06.good W07.good))) (append (append (append W08.good W09.good) (append W10.good W11.good)) (append (append W12.good W13.good) (append W14.good W15.good))))
def rotation (k : ℤ) := get (k+128).toNat
theorem passed {k : ℤ} (h : |k| ≤ 128) : Pass k (rotation k) := by
  rw [abs_le] at h
  have v := complete (k+128).toNat (by omega)
  rw [Nat.zero_add,show ((0:ℕ):ℤ)+(k+128).toNat-128=k by omega] at v
  exact v

end
end SphericalDesigns.Construction.Transform
