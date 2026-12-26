import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 3 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 3 :=
  Fast.Band.valid (r:=2) (k:=15) (s:=1) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 3 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
