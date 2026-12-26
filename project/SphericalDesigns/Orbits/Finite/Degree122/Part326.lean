import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows978 : Fast.Chunk cfg 978 1 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=1) (by decide +kernel)
theorem rows979 : Fast.Chunk cfg 979 1 :=
  Fast.Band.valid (r:=13) (k:=5) (s:=1) (by decide +kernel)
theorem rows980 : Fast.Chunk cfg 980 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
