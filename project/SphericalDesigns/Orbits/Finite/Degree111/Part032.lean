import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows383 : Fast.Chunk cfg 383 4 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)
theorem rows387 : Fast.Chunk cfg 387 4 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 4 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
