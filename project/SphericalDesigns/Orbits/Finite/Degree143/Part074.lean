import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows443 : Fast.Chunk cfg 443 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 2 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=2) (by decide +kernel)
theorem rows447 : Fast.Chunk cfg 447 2 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
