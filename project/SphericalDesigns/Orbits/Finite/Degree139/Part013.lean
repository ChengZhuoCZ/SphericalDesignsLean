import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows77 : Fast.Chunk cfg 77 2 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)
theorem rows79 : Fast.Chunk cfg 79 2 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows81 : Fast.Chunk cfg 81 2 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
