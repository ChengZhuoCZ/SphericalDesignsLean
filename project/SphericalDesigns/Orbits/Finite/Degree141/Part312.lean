import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows936 : Fast.Chunk cfg 936 1 :=
  Fast.Band.valid (r:=17) (k:=4) (s:=2) (by decide +kernel)
theorem rows937 : Fast.Chunk cfg 937 1 :=
  Fast.Band.valid (r:=17) (k:=6) (s:=2) (by decide +kernel)
theorem rows938 : Fast.Chunk cfg 938 1 :=
  Fast.Band.valid (r:=17) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
