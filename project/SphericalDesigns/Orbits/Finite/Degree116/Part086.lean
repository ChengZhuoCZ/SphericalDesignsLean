import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows258 : Fast.Chunk cfg 258 1 :=
  Fast.Band.valid (r:=2) (k:=33) (s:=1) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 1 :=
  Fast.Band.valid (r:=2) (k:=34) (s:=1) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 1 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
