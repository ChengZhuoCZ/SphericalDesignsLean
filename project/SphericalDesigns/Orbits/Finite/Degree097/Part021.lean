import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows186 : Fast.Chunk cfg 186 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=2) (by decide +kernel)
theorem rows189 : Fast.Chunk cfg 189 3 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)
theorem rows192 : Fast.Chunk cfg 192 3 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
