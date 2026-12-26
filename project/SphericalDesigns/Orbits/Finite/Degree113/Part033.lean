import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows296 : Fast.Chunk cfg 296 3 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 3 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=2) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 3 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
