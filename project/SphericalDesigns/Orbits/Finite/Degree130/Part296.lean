import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows888 : Fast.Chunk cfg 888 1 :=
  Fast.Band.valid (r:=10) (k:=29) (s:=1) (by decide +kernel)
theorem rows889 : Fast.Chunk cfg 889 1 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=1) (by decide +kernel)
theorem rows890 : Fast.Chunk cfg 890 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
