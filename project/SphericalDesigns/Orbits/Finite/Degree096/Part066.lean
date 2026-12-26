import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows587 : Fast.Chunk cfg 587 3 :=
  Fast.Band.valid (r:=9) (k:=3) (s:=1) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 3 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=1) (by decide +kernel)
theorem rows593 : Fast.Chunk cfg 593 3 :=
  Fast.Band.valid (r:=9) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
