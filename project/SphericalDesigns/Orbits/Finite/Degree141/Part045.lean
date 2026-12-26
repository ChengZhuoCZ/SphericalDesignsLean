import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows135 : Fast.Chunk cfg 135 1 :=
  Fast.Band.valid (r:=1) (k:=130) (s:=2) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 1 :=
  Fast.Band.valid (r:=1) (k:=132) (s:=2) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 1 :=
  Fast.Band.valid (r:=1) (k:=134) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
