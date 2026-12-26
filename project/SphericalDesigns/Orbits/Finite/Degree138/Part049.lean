import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows147 : Fast.Chunk cfg 147 1 :=
  Fast.Band.valid (r:=1) (k:=9) (s:=1) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 1 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=1) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 1 :=
  Fast.Band.valid (r:=1) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
