import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows276 : Fast.Chunk cfg 276 1 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 1 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=2) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 1 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
