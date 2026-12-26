import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows978 : Fast.Chunk cfg 978 1 :=
  Fast.Band.valid (r:=17) (k:=20) (s:=2) (by decide +kernel)
theorem rows979 : Fast.Chunk cfg 979 1 :=
  Fast.Band.valid (r:=17) (k:=22) (s:=2) (by decide +kernel)
theorem rows980 : Fast.Chunk cfg 980 1 :=
  Fast.Band.valid (r:=17) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
