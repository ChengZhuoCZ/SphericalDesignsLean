import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows313 : Fast.Chunk cfg 313 2 :=
  Fast.Band.valid (r:=6) (k:=52) (s:=2) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 2 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=2) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 2 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
