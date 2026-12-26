import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows555 : Fast.Chunk cfg 555 1 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=1) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 1 :=
  Fast.Band.valid (r:=4) (k:=57) (s:=1) (by decide +kernel)
theorem rows557 : Fast.Chunk cfg 557 1 :=
  Fast.Band.valid (r:=4) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
