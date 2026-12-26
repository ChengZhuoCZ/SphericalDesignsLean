import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1182 : Fast.Chunk cfg 1182 1 :=
  Fast.Band.valid (r:=14) (k:=7) (s:=1) (by decide +kernel)
theorem rows1183 : Fast.Chunk cfg 1183 1 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
