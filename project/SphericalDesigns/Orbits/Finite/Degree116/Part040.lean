import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 1 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 1 :=
  Fast.Band.valid (r:=1) (k:=5) (s:=1) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 1 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
