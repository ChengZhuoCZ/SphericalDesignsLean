import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows939 : Fast.Chunk cfg 939 1 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=1) (by decide +kernel)
theorem rows940 : Fast.Chunk cfg 940 1 :=
  Fast.Band.valid (r:=10) (k:=31) (s:=1) (by decide +kernel)
theorem rows941 : Fast.Chunk cfg 941 1 :=
  Fast.Band.valid (r:=10) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
