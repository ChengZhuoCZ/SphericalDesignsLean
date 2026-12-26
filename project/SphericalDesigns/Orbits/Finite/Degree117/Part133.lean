import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows399 : Fast.Chunk cfg 399 1 :=
  Fast.Band.valid (r:=7) (k:=58) (s:=2) (by decide +kernel)
theorem rows400 : Fast.Chunk cfg 400 1 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 1 :=
  Fast.Band.valid (r:=7) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
