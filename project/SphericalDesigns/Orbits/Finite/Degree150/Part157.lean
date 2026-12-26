import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 1 :=
  Fast.Band.valid (r:=3) (k:=49) (s:=1) (by decide +kernel)
theorem rows472 : Fast.Chunk cfg 472 1 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 1 :=
  Fast.Band.valid (r:=3) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
