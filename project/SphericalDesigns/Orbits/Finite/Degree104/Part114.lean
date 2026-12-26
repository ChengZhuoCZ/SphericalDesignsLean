import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows676 : Fast.Chunk cfg 676 2 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=1) (by decide +kernel)
theorem rows678 : Fast.Chunk cfg 678 2 :=
  Fast.Band.valid (r:=9) (k:=22) (s:=1) (by decide +kernel)
theorem rows680 : Fast.Chunk cfg 680 2 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
