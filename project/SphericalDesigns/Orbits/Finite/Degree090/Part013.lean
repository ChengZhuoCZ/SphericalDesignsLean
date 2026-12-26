import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows191 : Fast.Chunk cfg 191 5 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 5 :=
  Fast.Band.valid (r:=2) (k:=25) (s:=1) (by decide +kernel)
theorem rows201 : Fast.Chunk cfg 201 5 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
