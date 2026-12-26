import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows329 : Fast.Chunk cfg 329 2 :=
  Fast.Band.valid (r:=5) (k:=80) (s:=2) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 2 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=2) (by decide +kernel)
theorem rows333 : Fast.Chunk cfg 333 2 :=
  Fast.Band.valid (r:=5) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
