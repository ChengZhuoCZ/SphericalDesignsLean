import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows330 : Fast.Chunk cfg 330 1 :=
  Fast.Band.valid (r:=4) (k:=118) (s:=2) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 1 :=
  Fast.Band.valid (r:=4) (k:=120) (s:=2) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 1 :=
  Fast.Band.valid (r:=4) (k:=122) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
