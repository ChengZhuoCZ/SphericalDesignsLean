import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows178 : Fast.Chunk cfg 178 2 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=2) (by decide +kernel)
theorem rows180 : Fast.Chunk cfg 180 2 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 2 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
