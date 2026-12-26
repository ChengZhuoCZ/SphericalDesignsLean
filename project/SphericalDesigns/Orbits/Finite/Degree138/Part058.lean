import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows174 : Fast.Chunk cfg 174 1 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 1 :=
  Fast.Band.valid (r:=1) (k:=37) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 1 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
