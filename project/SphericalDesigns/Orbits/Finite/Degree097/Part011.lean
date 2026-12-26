import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows98 : Fast.Chunk cfg 98 3 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=2) (by decide +kernel)
theorem rows101 : Fast.Chunk cfg 101 3 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 3 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
