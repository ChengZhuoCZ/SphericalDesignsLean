import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows251 : Fast.Chunk cfg 251 5 :=
  Fast.Band.valid (r:=3) (k:=15) (s:=1) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 5 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=1) (by decide +kernel)
theorem rows261 : Fast.Chunk cfg 261 5 :=
  Fast.Band.valid (r:=3) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
