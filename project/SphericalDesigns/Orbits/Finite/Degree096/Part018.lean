import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 3 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=1) (by decide +kernel)
theorem rows165 : Fast.Chunk cfg 165 3 :=
  Fast.Band.valid (r:=1) (k:=69) (s:=1) (by decide +kernel)
theorem rows168 : Fast.Chunk cfg 168 3 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
