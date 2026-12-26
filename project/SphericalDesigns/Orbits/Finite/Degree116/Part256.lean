import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows768 : Fast.Chunk cfg 768 1 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=1) (by decide +kernel)
theorem rows769 : Fast.Chunk cfg 769 1 :=
  Fast.Band.valid (r:=9) (k:=5) (s:=1) (by decide +kernel)
theorem rows770 : Fast.Chunk cfg 770 1 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
