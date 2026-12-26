import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows351 : Fast.Chunk cfg 351 5 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 3 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=2) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 4 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
