import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows186 : Fast.Chunk cfg 186 1 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=1) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 1 :=
  Fast.Band.valid (r:=1) (k:=49) (s:=1) (by decide +kernel)
theorem rows188 : Fast.Chunk cfg 188 1 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
