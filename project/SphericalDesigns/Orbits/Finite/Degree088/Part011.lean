import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows163 : Fast.Chunk cfg 163 4 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 5 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 5 :=
  Fast.Band.valid (r:=2) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
