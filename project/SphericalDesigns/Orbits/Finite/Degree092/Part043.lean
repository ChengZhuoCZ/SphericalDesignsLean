import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows383 : Fast.Chunk cfg 383 1 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=1) (by decide +kernel)
theorem rows384 : Fast.Chunk cfg 384 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows387 : Fast.Chunk cfg 387 3 :=
  Fast.Band.valid (r:=5) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
