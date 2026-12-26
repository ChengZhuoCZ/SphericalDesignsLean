import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows276 : Fast.Chunk cfg 276 1 :=
  Fast.Band.valid (r:=2) (k:=9) (s:=1) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 1 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=1) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 1 :=
  Fast.Band.valid (r:=2) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
