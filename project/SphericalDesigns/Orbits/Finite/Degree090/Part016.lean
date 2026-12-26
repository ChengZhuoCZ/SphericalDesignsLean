import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows236 : Fast.Chunk cfg 236 5 :=
  Fast.Band.valid (r:=2) (k:=65) (s:=1) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 1 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=1) (by decide +kernel)
theorem rows242 : Fast.Chunk cfg 242 5 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
