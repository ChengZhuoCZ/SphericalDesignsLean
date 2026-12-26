import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows417 : Fast.Chunk cfg 417 2 :=
  Fast.Band.valid (r:=7) (k:=80) (s:=2) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
