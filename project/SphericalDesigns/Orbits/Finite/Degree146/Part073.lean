import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows219 : Fast.Chunk cfg 219 1 :=
  Fast.Band.valid (r:=1) (k:=73) (s:=1) (by decide +kernel)
theorem rows220 : Fast.Chunk cfg 220 1 :=
  Fast.Band.valid (r:=1) (k:=74) (s:=1) (by decide +kernel)
theorem rows221 : Fast.Chunk cfg 221 1 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
