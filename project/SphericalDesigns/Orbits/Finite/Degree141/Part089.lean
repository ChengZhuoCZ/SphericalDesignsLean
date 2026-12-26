import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows267 : Fast.Chunk cfg 267 1 :=
  Fast.Band.valid (r:=3) (k:=122) (s:=2) (by decide +kernel)
theorem rows268 : Fast.Chunk cfg 268 1 :=
  Fast.Band.valid (r:=3) (k:=124) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 1 :=
  Fast.Band.valid (r:=3) (k:=126) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
