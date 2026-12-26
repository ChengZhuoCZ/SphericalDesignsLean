import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows197 : Fast.Chunk cfg 197 6 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)
theorem rows203 : Fast.Chunk cfg 203 9 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 9 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087
