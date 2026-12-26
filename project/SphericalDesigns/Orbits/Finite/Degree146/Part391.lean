import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1173 : Fast.Chunk cfg 1173 1 :=
  Fast.Band.valid (r:=10) (k:=64) (s:=1) (by decide +kernel)
theorem rows1174 : Fast.Chunk cfg 1174 1 :=
  Fast.Band.valid (r:=10) (k:=65) (s:=1) (by decide +kernel)
theorem rows1175 : Fast.Chunk cfg 1175 1 :=
  Fast.Band.valid (r:=10) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
