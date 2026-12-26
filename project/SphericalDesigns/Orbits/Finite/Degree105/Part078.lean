import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows459 : Fast.Chunk cfg 459 2 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=2) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 2 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=2) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 2 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
