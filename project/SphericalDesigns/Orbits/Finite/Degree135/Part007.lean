import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 2 :=
  Fast.Band.valid (r:=0) (k:=86) (s:=2) (by decide +kernel)
theorem rows44 : Fast.Chunk cfg 44 2 :=
  Fast.Band.valid (r:=0) (k:=90) (s:=2) (by decide +kernel)
theorem rows46 : Fast.Chunk cfg 46 2 :=
  Fast.Band.valid (r:=0) (k:=94) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
