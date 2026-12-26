import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows837 : Fast.Chunk cfg 837 1 :=
  Fast.Band.valid (r:=14) (k:=52) (s:=2) (by decide +kernel)
theorem rows838 : Fast.Chunk cfg 838 1 :=
  Fast.Band.valid (r:=14) (k:=54) (s:=2) (by decide +kernel)
theorem rows839 : Fast.Chunk cfg 839 1 :=
  Fast.Band.valid (r:=14) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
