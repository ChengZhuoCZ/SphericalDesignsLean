import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows768 : Fast.Chunk cfg 768 1 :=
  Fast.Band.valid (r:=17) (k:=8) (s:=2) (by decide +kernel)
theorem rows769 : Fast.Chunk cfg 769 1 :=
  Fast.Band.valid (r:=17) (k:=10) (s:=2) (by decide +kernel)
theorem rows770 : Fast.Chunk cfg 770 1 :=
  Fast.Band.valid (r:=17) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
