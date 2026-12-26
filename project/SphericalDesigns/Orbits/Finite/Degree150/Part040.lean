import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 1 :=
  Fast.Band.valid (r:=0) (k:=121) (s:=1) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 1 :=
  Fast.Band.valid (r:=0) (k:=122) (s:=1) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 1 :=
  Fast.Band.valid (r:=0) (k:=123) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
