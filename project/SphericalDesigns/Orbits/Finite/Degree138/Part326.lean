import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows978 : Fast.Chunk cfg 978 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)
theorem rows979 : Fast.Chunk cfg 979 1 :=
  Fast.Band.valid (r:=11) (k:=1) (s:=1) (by decide +kernel)
theorem rows980 : Fast.Chunk cfg 980 1 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
