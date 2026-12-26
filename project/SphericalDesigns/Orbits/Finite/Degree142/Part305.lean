import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows915 : Fast.Chunk cfg 915 1 :=
  Fast.Band.valid (r:=7) (k:=83) (s:=1) (by decide +kernel)
theorem rows916 : Fast.Chunk cfg 916 1 :=
  Fast.Band.valid (r:=7) (k:=84) (s:=1) (by decide +kernel)
theorem rows917 : Fast.Chunk cfg 917 1 :=
  Fast.Band.valid (r:=7) (k:=85) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
