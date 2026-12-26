import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows384 : Fast.Chunk cfg 384 1 :=
  Fast.Band.valid (r:=6) (k:=26) (s:=2) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 1 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=2) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 1 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
