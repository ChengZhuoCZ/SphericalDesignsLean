import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows195 : Fast.Chunk cfg 195 3 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows198 : Fast.Chunk cfg 198 3 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)
theorem rows201 : Fast.Chunk cfg 201 3 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
