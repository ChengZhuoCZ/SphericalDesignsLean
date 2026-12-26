import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows420 : Fast.Chunk cfg 420 1 :=
  Fast.Band.valid (r:=2) (k:=129) (s:=1) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 1 :=
  Fast.Band.valid (r:=2) (k:=130) (s:=1) (by decide +kernel)
theorem rows422 : Fast.Chunk cfg 422 1 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
