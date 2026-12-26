import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows33 : Fast.Chunk cfg 33 1 :=
  Fast.Band.valid (r:=0) (k:=68) (s:=2) (by decide +kernel)
theorem rows34 : Fast.Chunk cfg 34 1 :=
  Fast.Band.valid (r:=0) (k:=70) (s:=2) (by decide +kernel)
theorem rows35 : Fast.Chunk cfg 35 1 :=
  Fast.Band.valid (r:=0) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
