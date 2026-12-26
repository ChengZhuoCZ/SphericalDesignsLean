import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1110 : Fast.Chunk cfg 1110 1 :=
  Fast.Band.valid (r:=11) (k:=44) (s:=1) (by decide +kernel)
theorem rows1111 : Fast.Chunk cfg 1111 1 :=
  Fast.Band.valid (r:=11) (k:=45) (s:=1) (by decide +kernel)
theorem rows1112 : Fast.Chunk cfg 1112 1 :=
  Fast.Band.valid (r:=11) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
