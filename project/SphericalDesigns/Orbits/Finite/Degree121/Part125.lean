import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows375 : Fast.Chunk cfg 375 1 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=2) (by decide +kernel)
theorem rows376 : Fast.Chunk cfg 376 1 :=
  Fast.Band.valid (r:=6) (k:=82) (s:=2) (by decide +kernel)
theorem rows377 : Fast.Chunk cfg 377 1 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
