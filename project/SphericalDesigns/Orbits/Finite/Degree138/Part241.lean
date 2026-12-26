import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows723 : Fast.Chunk cfg 723 1 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=1) (by decide +kernel)
theorem rows724 : Fast.Chunk cfg 724 1 :=
  Fast.Band.valid (r:=6) (k:=41) (s:=1) (by decide +kernel)
theorem rows725 : Fast.Chunk cfg 725 1 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
