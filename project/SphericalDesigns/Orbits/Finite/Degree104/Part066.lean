import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows393 : Fast.Chunk cfg 393 2 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)
theorem rows395 : Fast.Chunk cfg 395 2 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=1) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 2 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
