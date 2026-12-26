import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows888 : Fast.Chunk cfg 888 1 :=
  Fast.Band.valid (r:=15) (k:=68) (s:=2) (by decide +kernel)
theorem rows889 : Fast.Chunk cfg 889 1 :=
  Fast.Band.valid (r:=15) (k:=70) (s:=2) (by decide +kernel)
theorem rows890 : Fast.Chunk cfg 890 1 :=
  Fast.Band.valid (r:=15) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
