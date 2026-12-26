import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows297 : Fast.Chunk cfg 297 1 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)
theorem rows298 : Fast.Chunk cfg 298 1 :=
  Fast.Band.valid (r:=2) (k:=13) (s:=1) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 1 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
