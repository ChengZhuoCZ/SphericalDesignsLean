import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows192 : Fast.Chunk cfg 192 2 :=
  Fast.Band.valid (r:=1) (k:=90) (s:=1) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 2 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=1) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 1 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
