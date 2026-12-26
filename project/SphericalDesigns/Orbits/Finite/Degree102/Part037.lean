import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 2 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 2 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=1) (by decide +kernel)
theorem rows225 : Fast.Chunk cfg 225 2 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
