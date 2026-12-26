import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows556 : Fast.Chunk cfg 556 3 :=
  Fast.Band.valid (r:=19) (k:=12) (s:=2) (by decide +kernel)
theorem rows559 : Fast.Chunk cfg 559 3 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 3 :=
  Fast.Band.valid (r:=20) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
