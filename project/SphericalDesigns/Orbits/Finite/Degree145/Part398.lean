import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1194 : Fast.Chunk cfg 1194 1 :=
  Fast.Band.valid (r:=23) (k:=44) (s:=2) (by decide +kernel)
theorem rows1195 : Fast.Chunk cfg 1195 1 :=
  Fast.Band.valid (r:=23) (k:=46) (s:=2) (by decide +kernel)
theorem rows1196 : Fast.Chunk cfg 1196 1 :=
  Fast.Band.valid (r:=23) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
