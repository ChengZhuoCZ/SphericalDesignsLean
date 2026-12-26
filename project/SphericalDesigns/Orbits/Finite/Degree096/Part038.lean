import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows339 : Fast.Chunk cfg 339 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows342 : Fast.Chunk cfg 342 3 :=
  Fast.Band.valid (r:=4) (k:=3) (s:=1) (by decide +kernel)
theorem rows345 : Fast.Chunk cfg 345 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
