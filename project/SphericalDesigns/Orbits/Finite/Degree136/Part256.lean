import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows768 : Fast.Chunk cfg 768 1 :=
  Fast.Band.valid (r:=6) (k:=67) (s:=1) (by decide +kernel)
theorem rows769 : Fast.Chunk cfg 769 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=1) (by decide +kernel)
theorem rows770 : Fast.Chunk cfg 770 1 :=
  Fast.Band.valid (r:=6) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
