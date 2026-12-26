import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 1 :=
  Fast.Band.valid (r:=0) (k:=1) (s:=1) (by decide +kernel)
theorem rows1 : Fast.Chunk cfg 1 1 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=1) (by decide +kernel)
theorem rows2 : Fast.Chunk cfg 2 1 :=
  Fast.Band.valid (r:=0) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
