import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows183 : Fast.Chunk cfg 183 1 :=
  Fast.Band.valid (r:=1) (k:=67) (s:=1) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 1 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=1) (by decide +kernel)
theorem rows185 : Fast.Chunk cfg 185 1 :=
  Fast.Band.valid (r:=1) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
