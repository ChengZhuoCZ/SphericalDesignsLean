import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows141 : Fast.Chunk cfg 141 6 :=
  Fast.Band.valid (r:=1) (k:=63) (s:=1) (by decide +kernel)
theorem rows147 : Fast.Chunk cfg 147 7 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 7 :=
  Fast.Band.valid (r:=2) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
