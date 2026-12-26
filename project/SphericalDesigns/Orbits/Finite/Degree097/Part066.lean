import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows578 : Fast.Chunk cfg 578 3 :=
  Fast.Band.valid (r:=18) (k:=6) (s:=2) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 3 :=
  Fast.Band.valid (r:=18) (k:=12) (s:=2) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 3 :=
  Fast.Band.valid (r:=18) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
