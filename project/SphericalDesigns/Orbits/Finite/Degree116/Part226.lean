import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows678 : Fast.Chunk cfg 678 1 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=1) (by decide +kernel)
theorem rows679 : Fast.Chunk cfg 679 1 :=
  Fast.Band.valid (r:=7) (k:=29) (s:=1) (by decide +kernel)
theorem rows680 : Fast.Chunk cfg 680 1 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
