import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows469 : Fast.Chunk cfg 469 2 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)
theorem rows471 : Fast.Chunk cfg 471 2 :=
  Fast.Band.valid (r:=9) (k:=44) (s:=2) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 1 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
