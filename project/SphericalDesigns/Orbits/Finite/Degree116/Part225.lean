import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows675 : Fast.Chunk cfg 675 1 :=
  Fast.Band.valid (r:=7) (k:=25) (s:=1) (by decide +kernel)
theorem rows676 : Fast.Chunk cfg 676 1 :=
  Fast.Band.valid (r:=7) (k:=26) (s:=1) (by decide +kernel)
theorem rows677 : Fast.Chunk cfg 677 1 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
