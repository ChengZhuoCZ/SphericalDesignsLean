import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows267 : Fast.Chunk cfg 267 1 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=1) (by decide +kernel)
theorem rows268 : Fast.Chunk cfg 268 1 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
