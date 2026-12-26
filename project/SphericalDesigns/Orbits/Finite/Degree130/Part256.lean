import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows768 : Fast.Chunk cfg 768 1 :=
  Fast.Band.valid (r:=8) (k:=1) (s:=1) (by decide +kernel)
theorem rows769 : Fast.Chunk cfg 769 1 :=
  Fast.Band.valid (r:=8) (k:=2) (s:=1) (by decide +kernel)
theorem rows770 : Fast.Chunk cfg 770 1 :=
  Fast.Band.valid (r:=8) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
