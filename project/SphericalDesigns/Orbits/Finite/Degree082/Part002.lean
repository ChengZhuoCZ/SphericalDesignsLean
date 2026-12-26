import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows30 : Fast.Chunk cfg 30 5 :=
  Fast.Band.valid (r:=0) (k:=31) (s:=1) (by decide +kernel)
theorem rows35 : Fast.Chunk cfg 35 5 :=
  Fast.Band.valid (r:=0) (k:=36) (s:=1) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 5 :=
  Fast.Band.valid (r:=0) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
