import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows179 : Fast.Chunk cfg 179 7 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows186 : Fast.Chunk cfg 186 7 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 7 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
