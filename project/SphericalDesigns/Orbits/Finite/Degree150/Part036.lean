import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 1 :=
  Fast.Band.valid (r:=0) (k:=109) (s:=1) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 1 :=
  Fast.Band.valid (r:=0) (k:=110) (s:=1) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 1 :=
  Fast.Band.valid (r:=0) (k:=111) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
