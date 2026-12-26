import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows813 : Fast.Chunk cfg 813 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=1) (by decide +kernel)
theorem rows814 : Fast.Chunk cfg 814 1 :=
  Fast.Band.valid (r:=6) (k:=71) (s:=1) (by decide +kernel)
theorem rows815 : Fast.Chunk cfg 815 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
