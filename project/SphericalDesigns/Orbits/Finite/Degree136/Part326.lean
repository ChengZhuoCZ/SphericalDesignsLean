import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows978 : Fast.Chunk cfg 978 1 :=
  Fast.Band.valid (r:=9) (k:=34) (s:=1) (by decide +kernel)
theorem rows979 : Fast.Chunk cfg 979 1 :=
  Fast.Band.valid (r:=9) (k:=35) (s:=1) (by decide +kernel)
theorem rows980 : Fast.Chunk cfg 980 1 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
