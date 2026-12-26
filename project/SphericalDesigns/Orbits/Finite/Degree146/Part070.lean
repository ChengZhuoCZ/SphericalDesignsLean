import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows210 : Fast.Chunk cfg 210 1 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=1) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 1 :=
  Fast.Band.valid (r:=1) (k:=65) (s:=1) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 1 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
