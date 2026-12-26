import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows48 : Fast.Chunk cfg 48 2 :=
  Fast.Band.valid (r:=0) (k:=98) (s:=2) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 8 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows58 : Fast.Chunk cfg 58 8 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101
