import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows298 : Fast.Chunk cfg 298 6 :=
  Fast.Band.valid (r:=4) (k:=35) (s:=1) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 7 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 7 :=
  Fast.Band.valid (r:=5) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
