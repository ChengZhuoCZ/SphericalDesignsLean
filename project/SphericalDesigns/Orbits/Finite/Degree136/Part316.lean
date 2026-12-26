import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows948 : Fast.Chunk cfg 948 1 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=1) (by decide +kernel)
theorem rows949 : Fast.Chunk cfg 949 1 :=
  Fast.Band.valid (r:=9) (k:=5) (s:=1) (by decide +kernel)
theorem rows950 : Fast.Chunk cfg 950 1 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
