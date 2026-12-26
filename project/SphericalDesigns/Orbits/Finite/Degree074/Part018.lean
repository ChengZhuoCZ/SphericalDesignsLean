import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows356 : Fast.Chunk cfg 356 7 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows363 : Fast.Chunk cfg 363 7 :=
  Fast.Band.valid (r:=7) (k:=7) (s:=1) (by decide +kernel)
theorem rows370 : Fast.Chunk cfg 370 5 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
