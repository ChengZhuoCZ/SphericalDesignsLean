import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows143 : Fast.Chunk cfg 143 3 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 3 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=2) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
