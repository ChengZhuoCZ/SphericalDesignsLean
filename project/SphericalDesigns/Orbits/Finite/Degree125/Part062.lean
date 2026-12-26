import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows370 : Fast.Chunk cfg 370 2 :=
  Fast.Band.valid (r:=6) (k:=76) (s:=2) (by decide +kernel)
theorem rows372 : Fast.Chunk cfg 372 2 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=2) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 2 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
