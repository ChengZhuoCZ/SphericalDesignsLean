import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 1 :=
  Fast.Band.valid (r:=8) (k:=80) (s:=2) (by decide +kernel)
theorem rows472 : Fast.Chunk cfg 472 1 :=
  Fast.Band.valid (r:=8) (k:=82) (s:=2) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 1 :=
  Fast.Band.valid (r:=8) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
