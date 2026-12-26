import SphericalDesigns.Orbits.Finite.Degree079.Inputs

namespace SphericalDesigns.Orbits.Degree079
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows39 : Fast.Chunk cfg 39 14 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows53 : Fast.Chunk cfg 53 14 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 7 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree079
