import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 1 :=
  Fast.Band.valid (r:=3) (k:=37) (s:=1) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 1 :=
  Fast.Band.valid (r:=3) (k:=38) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 1 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
