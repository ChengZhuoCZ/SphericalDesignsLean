import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows201 : Fast.Chunk cfg 201 2 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=2) (by decide +kernel)
theorem rows203 : Fast.Chunk cfg 203 2 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 2 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
