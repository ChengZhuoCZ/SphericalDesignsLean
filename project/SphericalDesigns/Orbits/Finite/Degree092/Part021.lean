import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows186 : Fast.Chunk cfg 186 3 :=
  Fast.Band.valid (r:=2) (k:=9) (s:=1) (by decide +kernel)
theorem rows189 : Fast.Chunk cfg 189 3 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)
theorem rows192 : Fast.Chunk cfg 192 3 :=
  Fast.Band.valid (r:=2) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
