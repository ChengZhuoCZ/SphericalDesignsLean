import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows428 : Fast.Chunk cfg 428 3 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 3 :=
  Fast.Band.valid (r:=5) (k:=27) (s:=1) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 3 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
