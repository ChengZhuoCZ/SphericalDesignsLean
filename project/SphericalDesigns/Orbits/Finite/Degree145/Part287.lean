import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows861 : Fast.Chunk cfg 861 1 :=
  Fast.Band.valid (r:=14) (k:=44) (s:=2) (by decide +kernel)
theorem rows862 : Fast.Chunk cfg 862 1 :=
  Fast.Band.valid (r:=14) (k:=46) (s:=2) (by decide +kernel)
theorem rows863 : Fast.Chunk cfg 863 1 :=
  Fast.Band.valid (r:=14) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
