import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows57 : Fast.Chunk cfg 57 1 :=
  Fast.Band.valid (r:=0) (k:=58) (s:=1) (by decide +kernel)
theorem rows58 : Fast.Chunk cfg 58 1 :=
  Fast.Band.valid (r:=0) (k:=59) (s:=1) (by decide +kernel)
theorem rows59 : Fast.Chunk cfg 59 1 :=
  Fast.Band.valid (r:=0) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
