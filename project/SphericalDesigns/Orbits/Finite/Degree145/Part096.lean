import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows288 : Fast.Chunk cfg 288 1 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)
theorem rows289 : Fast.Chunk cfg 289 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
