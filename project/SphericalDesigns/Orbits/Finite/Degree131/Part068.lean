import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows407 : Fast.Chunk cfg 407 2 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 2 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=2) (by decide +kernel)
theorem rows411 : Fast.Chunk cfg 411 2 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
