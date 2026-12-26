import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows583 : Fast.Chunk cfg 583 2 :=
  Fast.Band.valid (r:=6) (k:=26) (s:=1) (by decide +kernel)
theorem rows585 : Fast.Chunk cfg 585 2 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=1) (by decide +kernel)
theorem rows587 : Fast.Chunk cfg 587 2 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
