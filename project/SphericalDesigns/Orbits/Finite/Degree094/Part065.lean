import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows575 : Fast.Chunk cfg 575 3 :=
  Fast.Band.valid (r:=9) (k:=9) (s:=1) (by decide +kernel)
theorem rows578 : Fast.Chunk cfg 578 3 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 3 :=
  Fast.Band.valid (r:=9) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
