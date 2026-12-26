import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows583 : Fast.Chunk cfg 583 2 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=1) (by decide +kernel)
theorem rows585 : Fast.Chunk cfg 585 2 :=
  Fast.Band.valid (r:=6) (k:=22) (s:=1) (by decide +kernel)
theorem rows587 : Fast.Chunk cfg 587 2 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
