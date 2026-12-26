import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1059 : Fast.Chunk cfg 1059 1 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)
theorem rows1060 : Fast.Chunk cfg 1060 1 :=
  Fast.Band.valid (r:=10) (k:=1) (s:=1) (by decide +kernel)
theorem rows1061 : Fast.Chunk cfg 1061 1 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
