import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows444 : Fast.Chunk cfg 444 1 :=
  Fast.Band.valid (r:=3) (k:=58) (s:=1) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 1 :=
  Fast.Band.valid (r:=3) (k:=59) (s:=1) (by decide +kernel)
theorem rows446 : Fast.Chunk cfg 446 1 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
