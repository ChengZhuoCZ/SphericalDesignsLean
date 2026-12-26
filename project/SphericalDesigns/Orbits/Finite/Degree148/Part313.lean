import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows939 : Fast.Chunk cfg 939 1 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)
theorem rows940 : Fast.Chunk cfg 940 1 :=
  Fast.Band.valid (r:=8) (k:=29) (s:=1) (by decide +kernel)
theorem rows941 : Fast.Chunk cfg 941 1 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
