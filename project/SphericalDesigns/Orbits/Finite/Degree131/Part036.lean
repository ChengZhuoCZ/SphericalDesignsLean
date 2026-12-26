import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 2 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 2 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 2 :=
  Fast.Band.valid (r:=3) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
