import SphericalDesigns.Moments.Horizontal
import SphericalDesigns.Enclosure.Literal

/-! Rows 2160 through 2160 for T = 1830. -/
namespace SphericalDesigns.Construction.Moments.T3.Block80
set_option maxHeartbeats 0
set_option maxRecDepth 65536
noncomputable section
noncomputable def packed : Array Line := #[
  ⟨wideNat% "AAAAAAABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
    wideNat% "AAAAAAAA///////////////////////////////////////////////////////////////////////4N7BbNpNR1KTznnSVzhkSMbom64ed6T7RP1dq4TvSnmyFwWYA",
    wideNat% "AAAAAAABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"⟩]

def sample (i : ℕ) : Line := (packed[i]?).getD default

theorem validated : ∀ j : Fin 1, check 1831830 (Enclosure.vector 307)
    (2160+j.val) (sample j.val) (sample (j.val+1)) := by decide +kernel

end
end SphericalDesigns.Construction.Moments.T3.Block80
