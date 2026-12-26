import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows425 : Fast.Chunk cfg 425 3 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)
theorem rows428 : Fast.Chunk cfg 428 3 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 3 :=
  Fast.Band.valid (r:=5) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
