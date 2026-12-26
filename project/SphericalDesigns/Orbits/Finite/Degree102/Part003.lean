import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows18 : Fast.Chunk cfg 18 2 :=
  Fast.Band.valid (r:=0) (k:=19) (s:=1) (by decide +kernel)
theorem rows20 : Fast.Chunk cfg 20 2 :=
  Fast.Band.valid (r:=0) (k:=21) (s:=1) (by decide +kernel)
theorem rows22 : Fast.Chunk cfg 22 2 :=
  Fast.Band.valid (r:=0) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
