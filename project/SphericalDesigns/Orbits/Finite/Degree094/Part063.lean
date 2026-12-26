import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows559 : Fast.Chunk cfg 559 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=1) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 3 :=
  Fast.Band.valid (r:=8) (k:=27) (s:=1) (by decide +kernel)
theorem rows565 : Fast.Chunk cfg 565 1 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
