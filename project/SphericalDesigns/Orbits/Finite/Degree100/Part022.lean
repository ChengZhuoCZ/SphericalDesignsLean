import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows194 : Fast.Chunk cfg 194 3 :=
  Fast.Band.valid (r:=2) (k:=3) (s:=1) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 3 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=1) (by decide +kernel)
theorem rows200 : Fast.Chunk cfg 200 3 :=
  Fast.Band.valid (r:=2) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
