import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows431 : Fast.Chunk cfg 431 3 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=2) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 3 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 3 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
