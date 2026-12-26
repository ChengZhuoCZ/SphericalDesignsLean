import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows555 : Fast.Chunk cfg 555 1 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 1 :=
  Fast.Band.valid (r:=4) (k:=33) (s:=1) (by decide +kernel)
theorem rows557 : Fast.Chunk cfg 557 1 :=
  Fast.Band.valid (r:=4) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
