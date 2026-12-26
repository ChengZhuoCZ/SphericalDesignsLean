import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 1 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 1 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 1 :=
  Fast.Band.valid (r:=1) (k:=98) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
