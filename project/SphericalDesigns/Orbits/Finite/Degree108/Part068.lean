import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows405 : Fast.Chunk cfg 405 2 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 2 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 2 :=
  Fast.Band.valid (r:=4) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
