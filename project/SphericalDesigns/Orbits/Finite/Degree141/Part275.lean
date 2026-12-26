import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows825 : Fast.Chunk cfg 825 1 :=
  Fast.Band.valid (r:=14) (k:=28) (s:=2) (by decide +kernel)
theorem rows826 : Fast.Chunk cfg 826 1 :=
  Fast.Band.valid (r:=14) (k:=30) (s:=2) (by decide +kernel)
theorem rows827 : Fast.Chunk cfg 827 1 :=
  Fast.Band.valid (r:=14) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
