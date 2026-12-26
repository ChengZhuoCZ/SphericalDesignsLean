import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows316 : Fast.Chunk cfg 316 2 :=
  Fast.Band.valid (r:=3) (k:=26) (s:=1) (by decide +kernel)
theorem rows318 : Fast.Chunk cfg 318 2 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 2 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
