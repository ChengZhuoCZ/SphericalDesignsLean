import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 2 :=
  Fast.Band.valid (r:=2) (k:=74) (s:=1) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 2 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=1) (by decide +kernel)
theorem rows285 : Fast.Chunk cfg 285 2 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
