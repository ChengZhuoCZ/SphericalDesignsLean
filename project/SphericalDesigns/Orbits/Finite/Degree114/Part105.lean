import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows625 : Fast.Chunk cfg 625 2 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=1) (by decide +kernel)
theorem rows627 : Fast.Chunk cfg 627 2 :=
  Fast.Band.valid (r:=6) (k:=58) (s:=1) (by decide +kernel)
theorem rows629 : Fast.Chunk cfg 629 2 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
