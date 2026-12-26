import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows888 : Fast.Chunk cfg 888 1 :=
  Fast.Band.valid (r:=9) (k:=34) (s:=1) (by decide +kernel)
theorem rows889 : Fast.Chunk cfg 889 1 :=
  Fast.Band.valid (r:=9) (k:=35) (s:=1) (by decide +kernel)
theorem rows890 : Fast.Chunk cfg 890 1 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
