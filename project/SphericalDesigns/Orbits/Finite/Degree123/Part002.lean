import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows18 : Fast.Chunk cfg 18 3 :=
  Fast.Band.valid (r:=0) (k:=38) (s:=2) (by decide +kernel)
theorem rows21 : Fast.Chunk cfg 21 3 :=
  Fast.Band.valid (r:=0) (k:=44) (s:=2) (by decide +kernel)
theorem rows24 : Fast.Chunk cfg 24 3 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
