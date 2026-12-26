import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 3 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)
theorem rows129 : Fast.Chunk cfg 129 3 :=
  Fast.Band.valid (r:=1) (k:=33) (s:=1) (by decide +kernel)
theorem rows132 : Fast.Chunk cfg 132 3 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
