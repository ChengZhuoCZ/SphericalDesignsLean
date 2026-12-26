import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows509 : Fast.Chunk cfg 509 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 2 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows513 : Fast.Chunk cfg 513 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
