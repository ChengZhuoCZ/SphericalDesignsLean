import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows405 : Fast.Chunk cfg 405 1 :=
  Fast.Band.valid (r:=2) (k:=120) (s:=1) (by decide +kernel)
theorem rows406 : Fast.Chunk cfg 406 1 :=
  Fast.Band.valid (r:=2) (k:=121) (s:=1) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 1 :=
  Fast.Band.valid (r:=2) (k:=122) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
