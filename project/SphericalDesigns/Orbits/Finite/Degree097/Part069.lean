import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows602 : Fast.Chunk cfg 602 3 :=
  Fast.Band.valid (r:=20) (k:=6) (s:=2) (by decide +kernel)
theorem rows605 : Fast.Chunk cfg 605 3 :=
  Fast.Band.valid (r:=20) (k:=12) (s:=2) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 3 :=
  Fast.Band.valid (r:=21) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
