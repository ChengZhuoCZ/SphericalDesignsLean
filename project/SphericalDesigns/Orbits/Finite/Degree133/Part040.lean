import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 1 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 1 :=
  Fast.Band.valid (r:=1) (k:=110) (s:=2) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 1 :=
  Fast.Band.valid (r:=1) (k:=112) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
