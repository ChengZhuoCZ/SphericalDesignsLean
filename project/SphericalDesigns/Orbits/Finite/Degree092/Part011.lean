import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows98 : Fast.Chunk cfg 98 3 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=1) (by decide +kernel)
theorem rows101 : Fast.Chunk cfg 101 3 :=
  Fast.Band.valid (r:=1) (k:=9) (s:=1) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 3 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
