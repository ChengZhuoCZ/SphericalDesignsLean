import SphericalDesigns.Orbits.Finite.Degree083.Inputs

namespace SphericalDesigns.Orbits.Degree083
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows163 : Fast.Chunk cfg 163 6 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 10 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 10 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree083
