import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows267 : Fast.Chunk cfg 267 2 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 2 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 2 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
