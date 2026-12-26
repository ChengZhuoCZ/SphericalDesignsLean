import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1029 : Fast.Chunk cfg 1029 1 :=
  Fast.Band.valid (r:=18) (k:=44) (s:=2) (by decide +kernel)
theorem rows1030 : Fast.Chunk cfg 1030 1 :=
  Fast.Band.valid (r:=18) (k:=46) (s:=2) (by decide +kernel)
theorem rows1031 : Fast.Chunk cfg 1031 1 :=
  Fast.Band.valid (r:=18) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
