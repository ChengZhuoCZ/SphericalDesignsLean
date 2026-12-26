import SphericalDesigns.Orbits.Finite.Degree083.Inputs

namespace SphericalDesigns.Orbits.Degree083
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows189 : Fast.Chunk cfg 189 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 10 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows201 : Fast.Chunk cfg 201 8 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree083
