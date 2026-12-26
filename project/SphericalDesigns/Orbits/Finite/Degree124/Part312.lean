import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows936 : Fast.Chunk cfg 936 1 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)
theorem rows937 : Fast.Chunk cfg 937 1 :=
  Fast.Band.valid (r:=11) (k:=3) (s:=1) (by decide +kernel)
theorem rows938 : Fast.Chunk cfg 938 1 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
