import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows408 : Fast.Chunk cfg 408 1 :=
  Fast.Band.valid (r:=2) (k:=117) (s:=1) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 1 :=
  Fast.Band.valid (r:=2) (k:=118) (s:=1) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 1 :=
  Fast.Band.valid (r:=2) (k:=119) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
