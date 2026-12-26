import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows383 : Fast.Chunk cfg 383 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=2) (by decide +kernel)
theorem rows387 : Fast.Chunk cfg 387 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
