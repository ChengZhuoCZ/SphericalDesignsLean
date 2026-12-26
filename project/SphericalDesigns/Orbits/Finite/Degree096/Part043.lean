import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows384 : Fast.Chunk cfg 384 3 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)
theorem rows387 : Fast.Chunk cfg 387 3 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)
theorem rows390 : Fast.Chunk cfg 390 3 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
