import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows356 : Fast.Chunk cfg 356 3 :=
  Fast.Band.valid (r:=4) (k:=33) (s:=1) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 3 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=1) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 3 :=
  Fast.Band.valid (r:=4) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
