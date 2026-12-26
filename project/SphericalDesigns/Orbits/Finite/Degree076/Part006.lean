import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows106 : Fast.Chunk cfg 106 6 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 6 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)
theorem rows118 : Fast.Chunk cfg 118 6 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
