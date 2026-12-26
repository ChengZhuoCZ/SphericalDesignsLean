import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows837 : Fast.Chunk cfg 837 1 :=
  Fast.Band.valid (r:=22) (k:=4) (s:=2) (by decide +kernel)
theorem rows838 : Fast.Chunk cfg 838 1 :=
  Fast.Band.valid (r:=22) (k:=6) (s:=2) (by decide +kernel)
theorem rows839 : Fast.Chunk cfg 839 1 :=
  Fast.Band.valid (r:=22) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
