import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows443 : Fast.Chunk cfg 443 2 :=
  Fast.Band.valid (r:=8) (k:=56) (s:=2) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 2 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)
theorem rows447 : Fast.Chunk cfg 447 2 :=
  Fast.Band.valid (r:=8) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
