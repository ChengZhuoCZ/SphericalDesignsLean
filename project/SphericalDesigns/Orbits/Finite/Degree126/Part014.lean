import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 1 :=
  Fast.Band.valid (r:=0) (k:=43) (s:=1) (by decide +kernel)
theorem rows43 : Fast.Chunk cfg 43 1 :=
  Fast.Band.valid (r:=0) (k:=44) (s:=1) (by decide +kernel)
theorem rows44 : Fast.Chunk cfg 44 1 :=
  Fast.Band.valid (r:=0) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
