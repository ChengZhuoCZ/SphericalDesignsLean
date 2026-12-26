import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows122 : Fast.Chunk cfg 122 3 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=2) (by decide +kernel)
theorem rows125 : Fast.Chunk cfg 125 7 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows132 : Fast.Chunk cfg 132 7 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
