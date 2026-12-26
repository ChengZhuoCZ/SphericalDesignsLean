import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows458 : Fast.Chunk cfg 458 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 2 :=
  Fast.Band.valid (r:=5) (k:=26) (s:=1) (by decide +kernel)
theorem rows462 : Fast.Chunk cfg 462 2 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
