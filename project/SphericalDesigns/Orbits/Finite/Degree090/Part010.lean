import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows150 : Fast.Chunk cfg 150 5 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 5 :=
  Fast.Band.valid (r:=1) (k:=65) (s:=1) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 5 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
