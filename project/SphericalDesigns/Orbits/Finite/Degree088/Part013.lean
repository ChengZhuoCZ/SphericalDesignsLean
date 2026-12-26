import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows192 : Fast.Chunk cfg 192 5 :=
  Fast.Band.valid (r:=2) (k:=25) (s:=1) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 5 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows202 : Fast.Chunk cfg 202 5 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
