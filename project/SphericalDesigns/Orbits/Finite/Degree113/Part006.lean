import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 2 :=
  Fast.Band.valid (r:=0) (k:=110) (s:=2) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 3 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows59 : Fast.Chunk cfg 59 3 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
