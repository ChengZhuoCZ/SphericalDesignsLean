import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows511 : Fast.Chunk cfg 511 2 :=
  Fast.Band.valid (r:=6) (k:=2) (s:=1) (by decide +kernel)
theorem rows513 : Fast.Chunk cfg 513 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=1) (by decide +kernel)
theorem rows515 : Fast.Chunk cfg 515 2 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
