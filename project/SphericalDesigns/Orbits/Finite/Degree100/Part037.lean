import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows329 : Fast.Chunk cfg 329 3 :=
  Fast.Band.valid (r:=3) (k:=57) (s:=1) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 3 :=
  Fast.Band.valid (r:=3) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
