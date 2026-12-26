import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1032 : Fast.Chunk cfg 1032 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=1) (by decide +kernel)
theorem rows1033 : Fast.Chunk cfg 1033 1 :=
  Fast.Band.valid (r:=13) (k:=7) (s:=1) (by decide +kernel)
theorem rows1034 : Fast.Chunk cfg 1034 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
