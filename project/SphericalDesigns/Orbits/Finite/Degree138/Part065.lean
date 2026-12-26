import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows195 : Fast.Chunk cfg 195 1 :=
  Fast.Band.valid (r:=1) (k:=57) (s:=1) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 1 :=
  Fast.Band.valid (r:=1) (k:=58) (s:=1) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 1 :=
  Fast.Band.valid (r:=1) (k:=59) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
