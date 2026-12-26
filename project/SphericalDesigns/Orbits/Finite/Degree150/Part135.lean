import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows405 : Fast.Chunk cfg 405 1 :=
  Fast.Band.valid (r:=2) (k:=114) (s:=1) (by decide +kernel)
theorem rows406 : Fast.Chunk cfg 406 1 :=
  Fast.Band.valid (r:=2) (k:=115) (s:=1) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 1 :=
  Fast.Band.valid (r:=2) (k:=116) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
