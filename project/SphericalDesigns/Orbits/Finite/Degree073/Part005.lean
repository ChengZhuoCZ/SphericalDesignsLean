import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows99 : Fast.Chunk cfg 99 5 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 7 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 7 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
