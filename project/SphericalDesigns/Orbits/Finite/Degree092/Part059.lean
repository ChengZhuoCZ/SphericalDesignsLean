import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows522 : Fast.Chunk cfg 522 3 :=
  Fast.Band.valid (r:=8) (k:=3) (s:=1) (by decide +kernel)
theorem rows525 : Fast.Chunk cfg 525 3 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)
theorem rows528 : Fast.Chunk cfg 528 3 :=
  Fast.Band.valid (r:=8) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
