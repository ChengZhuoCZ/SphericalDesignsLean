import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows888 : Fast.Chunk cfg 888 1 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=1) (by decide +kernel)
theorem rows889 : Fast.Chunk cfg 889 1 :=
  Fast.Band.valid (r:=7) (k:=29) (s:=1) (by decide +kernel)
theorem rows890 : Fast.Chunk cfg 890 1 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
