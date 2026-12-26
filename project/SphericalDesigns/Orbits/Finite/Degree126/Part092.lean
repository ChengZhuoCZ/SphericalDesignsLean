import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows276 : Fast.Chunk cfg 276 1 :=
  Fast.Band.valid (r:=2) (k:=31) (s:=1) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 1 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=1) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 1 :=
  Fast.Band.valid (r:=2) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
