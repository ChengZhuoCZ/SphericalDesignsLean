import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows267 : Fast.Chunk cfg 267 1 :=
  Fast.Band.valid (r:=2) (k:=22) (s:=1) (by decide +kernel)
theorem rows268 : Fast.Chunk cfg 268 1 :=
  Fast.Band.valid (r:=2) (k:=23) (s:=1) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 1 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
