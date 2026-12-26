import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows315 : Fast.Chunk cfg 315 1 :=
  Fast.Band.valid (r:=2) (k:=74) (s:=1) (by decide +kernel)
theorem rows316 : Fast.Chunk cfg 316 1 :=
  Fast.Band.valid (r:=2) (k:=75) (s:=1) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 1 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
