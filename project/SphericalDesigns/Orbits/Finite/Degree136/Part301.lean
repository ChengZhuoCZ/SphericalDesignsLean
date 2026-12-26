import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows903 : Fast.Chunk cfg 903 1 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)
theorem rows904 : Fast.Chunk cfg 904 1 :=
  Fast.Band.valid (r:=8) (k:=33) (s:=1) (by decide +kernel)
theorem rows905 : Fast.Chunk cfg 905 1 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
