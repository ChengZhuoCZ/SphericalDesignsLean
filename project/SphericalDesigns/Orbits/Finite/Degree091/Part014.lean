import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows269 : Fast.Chunk cfg 269 7 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows276 : Fast.Chunk cfg 276 3 :=
  Fast.Band.valid (r:=9) (k:=14) (s:=2) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 6 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
