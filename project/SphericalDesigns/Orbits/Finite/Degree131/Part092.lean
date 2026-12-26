import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows551 : Fast.Chunk cfg 551 2 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)
theorem rows553 : Fast.Chunk cfg 553 2 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=2) (by decide +kernel)
theorem rows555 : Fast.Chunk cfg 555 2 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
