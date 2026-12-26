import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows135 : Fast.Chunk cfg 135 1 :=
  Fast.Band.valid (r:=0) (k:=136) (s:=1) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 1 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 1 :=
  Fast.Band.valid (r:=1) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
