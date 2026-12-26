import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows963 : Fast.Chunk cfg 963 1 :=
  Fast.Band.valid (r:=17) (k:=58) (s:=2) (by decide +kernel)
theorem rows964 : Fast.Chunk cfg 964 1 :=
  Fast.Band.valid (r:=17) (k:=60) (s:=2) (by decide +kernel)
theorem rows965 : Fast.Chunk cfg 965 1 :=
  Fast.Band.valid (r:=17) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
