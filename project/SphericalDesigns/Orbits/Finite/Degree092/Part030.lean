import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows266 : Fast.Chunk cfg 266 3 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 3 :=
  Fast.Band.valid (r:=3) (k:=15) (s:=1) (by decide +kernel)
theorem rows272 : Fast.Chunk cfg 272 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
