import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows552 : Fast.Chunk cfg 552 3 :=
  Fast.Band.valid (r:=16) (k:=18) (s:=2) (by decide +kernel)
theorem rows555 : Fast.Chunk cfg 555 3 :=
  Fast.Band.valid (r:=16) (k:=24) (s:=2) (by decide +kernel)
theorem rows558 : Fast.Chunk cfg 558 2 :=
  Fast.Band.valid (r:=16) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
