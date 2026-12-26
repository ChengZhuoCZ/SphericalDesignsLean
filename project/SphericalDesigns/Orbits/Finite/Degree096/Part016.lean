import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 3 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=1) (by decide +kernel)
theorem rows147 : Fast.Chunk cfg 147 3 :=
  Fast.Band.valid (r:=1) (k:=51) (s:=1) (by decide +kernel)
theorem rows150 : Fast.Chunk cfg 150 3 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
