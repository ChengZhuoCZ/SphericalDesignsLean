import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows496 : Fast.Chunk cfg 496 3 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows499 : Fast.Chunk cfg 499 3 :=
  Fast.Band.valid (r:=7) (k:=3) (s:=1) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 3 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
