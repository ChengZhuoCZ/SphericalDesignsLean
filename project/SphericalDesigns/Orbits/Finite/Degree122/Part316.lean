import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows948 : Fast.Chunk cfg 948 1 :=
  Fast.Band.valid (r:=12) (k:=1) (s:=1) (by decide +kernel)
theorem rows949 : Fast.Chunk cfg 949 1 :=
  Fast.Band.valid (r:=12) (k:=2) (s:=1) (by decide +kernel)
theorem rows950 : Fast.Chunk cfg 950 1 :=
  Fast.Band.valid (r:=12) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
