import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 1 :=
  Fast.Band.valid (r:=7) (k:=34) (s:=2) (by decide +kernel)
theorem rows472 : Fast.Chunk cfg 472 1 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=2) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 1 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
