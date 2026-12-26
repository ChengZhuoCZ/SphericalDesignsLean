import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows318 : Fast.Chunk cfg 318 7 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 7 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 3 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
