import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows575 : Fast.Chunk cfg 575 3 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows578 : Fast.Chunk cfg 578 3 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 1 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
