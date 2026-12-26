import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows903 : Fast.Chunk cfg 903 1 :=
  Fast.Band.valid (r:=9) (k:=49) (s:=1) (by decide +kernel)
theorem rows904 : Fast.Chunk cfg 904 1 :=
  Fast.Band.valid (r:=9) (k:=50) (s:=1) (by decide +kernel)
theorem rows905 : Fast.Chunk cfg 905 1 :=
  Fast.Band.valid (r:=9) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
