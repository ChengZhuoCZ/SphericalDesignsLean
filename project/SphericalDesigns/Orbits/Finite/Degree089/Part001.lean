import SphericalDesigns.Orbits.Finite.Degree089.Inputs

namespace SphericalDesigns.Orbits.Degree089
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows30 : Fast.Chunk cfg 30 10 :=
  Fast.Band.valid (r:=0) (k:=62) (s:=2) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 4 :=
  Fast.Band.valid (r:=0) (k:=82) (s:=2) (by decide +kernel)
theorem rows44 : Fast.Chunk cfg 44 10 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree089
