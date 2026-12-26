import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows111 : Fast.Chunk cfg 111 8 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=2) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 8 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 7 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101
