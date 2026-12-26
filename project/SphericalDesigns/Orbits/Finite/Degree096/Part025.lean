import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows224 : Fast.Chunk cfg 224 3 :=
  Fast.Band.valid (r:=2) (k:=39) (s:=1) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 3 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
