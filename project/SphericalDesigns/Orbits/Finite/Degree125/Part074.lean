import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows441 : Fast.Chunk cfg 441 2 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=2) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 2 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 2 :=
  Fast.Band.valid (r:=8) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
