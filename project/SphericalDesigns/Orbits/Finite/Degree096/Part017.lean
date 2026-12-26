import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows153 : Fast.Chunk cfg 153 3 :=
  Fast.Band.valid (r:=1) (k:=57) (s:=1) (by decide +kernel)
theorem rows156 : Fast.Chunk cfg 156 3 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows159 : Fast.Chunk cfg 159 3 :=
  Fast.Band.valid (r:=1) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
