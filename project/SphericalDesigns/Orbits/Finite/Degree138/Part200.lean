import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows600 : Fast.Chunk cfg 600 1 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows601 : Fast.Chunk cfg 601 1 :=
  Fast.Band.valid (r:=5) (k:=7) (s:=1) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 1 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
