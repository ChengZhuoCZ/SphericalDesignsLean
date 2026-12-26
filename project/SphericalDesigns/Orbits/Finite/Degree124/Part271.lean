import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows813 : Fast.Chunk cfg 813 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)
theorem rows814 : Fast.Chunk cfg 814 1 :=
  Fast.Band.valid (r:=8) (k:=39) (s:=1) (by decide +kernel)
theorem rows815 : Fast.Chunk cfg 815 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
