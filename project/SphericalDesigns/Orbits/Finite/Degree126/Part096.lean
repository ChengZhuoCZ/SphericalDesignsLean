import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows288 : Fast.Chunk cfg 288 1 :=
  Fast.Band.valid (r:=2) (k:=43) (s:=1) (by decide +kernel)
theorem rows289 : Fast.Chunk cfg 289 1 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=1) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 1 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
