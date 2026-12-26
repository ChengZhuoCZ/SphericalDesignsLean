import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows933 : Fast.Chunk cfg 933 1 :=
  Fast.Band.valid (r:=16) (k:=76) (s:=2) (by decide +kernel)
theorem rows934 : Fast.Chunk cfg 934 1 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows935 : Fast.Chunk cfg 935 1 :=
  Fast.Band.valid (r:=17) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
