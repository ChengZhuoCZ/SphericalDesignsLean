import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows933 : Fast.Chunk cfg 933 1 :=
  Fast.Band.valid (r:=11) (k:=21) (s:=1) (by decide +kernel)
theorem rows934 : Fast.Chunk cfg 934 1 :=
  Fast.Band.valid (r:=11) (k:=22) (s:=1) (by decide +kernel)
theorem rows935 : Fast.Chunk cfg 935 1 :=
  Fast.Band.valid (r:=11) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
