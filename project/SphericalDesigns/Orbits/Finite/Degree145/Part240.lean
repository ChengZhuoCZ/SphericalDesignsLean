import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows720 : Fast.Chunk cfg 720 1 :=
  Fast.Band.valid (r:=11) (k:=56) (s:=2) (by decide +kernel)
theorem rows721 : Fast.Chunk cfg 721 1 :=
  Fast.Band.valid (r:=11) (k:=58) (s:=2) (by decide +kernel)
theorem rows722 : Fast.Chunk cfg 722 1 :=
  Fast.Band.valid (r:=11) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
