import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows131 : Fast.Chunk cfg 131 2 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)
theorem rows133 : Fast.Chunk cfg 133 2 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows135 : Fast.Chunk cfg 135 2 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
