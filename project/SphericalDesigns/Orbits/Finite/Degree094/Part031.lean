import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 3 :=
  Fast.Band.valid (r:=3) (k:=15) (s:=1) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 3 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
