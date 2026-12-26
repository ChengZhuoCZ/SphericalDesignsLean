import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 3 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 3 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 3 :=
  Fast.Band.valid (r:=3) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
