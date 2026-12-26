import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows131 : Fast.Chunk cfg 131 4 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows135 : Fast.Chunk cfg 135 4 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 4 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
