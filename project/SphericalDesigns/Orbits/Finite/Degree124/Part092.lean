import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows276 : Fast.Chunk cfg 276 1 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 1 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 1 :=
  Fast.Band.valid (r:=2) (k:=37) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
