import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows753 : Fast.Chunk cfg 753 1 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=1) (by decide +kernel)
theorem rows754 : Fast.Chunk cfg 754 1 :=
  Fast.Band.valid (r:=8) (k:=43) (s:=1) (by decide +kernel)
theorem rows755 : Fast.Chunk cfg 755 1 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
