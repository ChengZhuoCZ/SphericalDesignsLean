import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows164 : Fast.Chunk cfg 164 5 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 5 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows174 : Fast.Chunk cfg 174 5 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
