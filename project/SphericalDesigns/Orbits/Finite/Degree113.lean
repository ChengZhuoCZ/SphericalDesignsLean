import SphericalDesigns.Orbits.Finite.Degree113.Part000
import SphericalDesigns.Orbits.Finite.Degree113.Part001
import SphericalDesigns.Orbits.Finite.Degree113.Part002
import SphericalDesigns.Orbits.Finite.Degree113.Part003
import SphericalDesigns.Orbits.Finite.Degree113.Part004
import SphericalDesigns.Orbits.Finite.Degree113.Part005
import SphericalDesigns.Orbits.Finite.Degree113.Part006
import SphericalDesigns.Orbits.Finite.Degree113.Part007
import SphericalDesigns.Orbits.Finite.Degree113.Part008
import SphericalDesigns.Orbits.Finite.Degree113.Part009
import SphericalDesigns.Orbits.Finite.Degree113.Part010
import SphericalDesigns.Orbits.Finite.Degree113.Part011
import SphericalDesigns.Orbits.Finite.Degree113.Part012
import SphericalDesigns.Orbits.Finite.Degree113.Part013
import SphericalDesigns.Orbits.Finite.Degree113.Part014
import SphericalDesigns.Orbits.Finite.Degree113.Part015
import SphericalDesigns.Orbits.Finite.Degree113.Part016
import SphericalDesigns.Orbits.Finite.Degree113.Part017
import SphericalDesigns.Orbits.Finite.Degree113.Part018
import SphericalDesigns.Orbits.Finite.Degree113.Part019
import SphericalDesigns.Orbits.Finite.Degree113.Part020
import SphericalDesigns.Orbits.Finite.Degree113.Part021
import SphericalDesigns.Orbits.Finite.Degree113.Part022
import SphericalDesigns.Orbits.Finite.Degree113.Part023
import SphericalDesigns.Orbits.Finite.Degree113.Part024
import SphericalDesigns.Orbits.Finite.Degree113.Part025
import SphericalDesigns.Orbits.Finite.Degree113.Part026
import SphericalDesigns.Orbits.Finite.Degree113.Part027
import SphericalDesigns.Orbits.Finite.Degree113.Part028
import SphericalDesigns.Orbits.Finite.Degree113.Part029
import SphericalDesigns.Orbits.Finite.Degree113.Part030
import SphericalDesigns.Orbits.Finite.Degree113.Part031
import SphericalDesigns.Orbits.Finite.Degree113.Part032
import SphericalDesigns.Orbits.Finite.Degree113.Part033
import SphericalDesigns.Orbits.Finite.Degree113.Part034
import SphericalDesigns.Orbits.Finite.Degree113.Part035
import SphericalDesigns.Orbits.Finite.Degree113.Part036
import SphericalDesigns.Orbits.Finite.Degree113.Part037
import SphericalDesigns.Orbits.Finite.Degree113.Part038
import SphericalDesigns.Orbits.Finite.Degree113.Part039
import SphericalDesigns.Orbits.Finite.Degree113.Part040
import SphericalDesigns.Orbits.Finite.Degree113.Part041
import SphericalDesigns.Orbits.Finite.Degree113.Part042
import SphericalDesigns.Orbits.Finite.Degree113.Part043
import SphericalDesigns.Orbits.Finite.Degree113.Part044
import SphericalDesigns.Orbits.Finite.Degree113.Part045
import SphericalDesigns.Orbits.Finite.Degree113.Part046
import SphericalDesigns.Orbits.Finite.Degree113.Part047
import SphericalDesigns.Orbits.Finite.Degree113.Part048
import SphericalDesigns.Orbits.Finite.Degree113.Part049
import SphericalDesigns.Orbits.Finite.Degree113.Part050
import SphericalDesigns.Orbits.Finite.Degree113.Part051
import SphericalDesigns.Orbits.Finite.Degree113.Part052
import SphericalDesigns.Orbits.Finite.Degree113.Part053
import SphericalDesigns.Orbits.Finite.Degree113.Part054
import SphericalDesigns.Orbits.Finite.Degree113.Part055
import SphericalDesigns.Orbits.Finite.Degree113.Part056
import SphericalDesigns.Orbits.Finite.Degree113.Part057
import SphericalDesigns.Orbits.Finite.Degree113.Part058
import SphericalDesigns.Orbits.Finite.Degree113.Part059
import SphericalDesigns.Orbits.Finite.Degree113.Part060
import SphericalDesigns.Orbits.Finite.Degree113.Part061
import SphericalDesigns.Orbits.Finite.Degree113.Part062
import SphericalDesigns.Orbits.Finite.Degree113.Part063

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 113 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows3) (Fast.combine rows6 (Fast.combine rows9 rows12))) (Fast.combine (Fast.combine rows15 (Fast.combine rows18 rows21)) (Fast.combine rows24 (Fast.combine rows27 rows30)))) (Fast.combine (Fast.combine (Fast.combine rows33 (Fast.combine rows36 rows39)) (Fast.combine rows42 (Fast.combine rows45 rows48))) (Fast.combine (Fast.combine rows51 (Fast.combine rows54 rows56)) (Fast.combine rows59 (Fast.combine rows62 rows65))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows68 (Fast.combine rows71 rows74)) (Fast.combine rows77 (Fast.combine rows80 rows83))) (Fast.combine (Fast.combine rows86 (Fast.combine rows89 rows92)) (Fast.combine rows95 (Fast.combine rows98 rows101)))) (Fast.combine (Fast.combine (Fast.combine rows104 (Fast.combine rows107 rows110)) (Fast.combine rows113 (Fast.combine rows116 rows119))) (Fast.combine (Fast.combine rows122 (Fast.combine rows125 rows128)) (Fast.combine rows131 (Fast.combine rows134 rows137)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows140 (Fast.combine rows143 rows146)) (Fast.combine rows149 (Fast.combine rows152 rows155))) (Fast.combine (Fast.combine rows158 (Fast.combine rows161 rows164)) (Fast.combine rows167 (Fast.combine rows170 rows173)))) (Fast.combine (Fast.combine (Fast.combine rows176 (Fast.combine rows179 rows182)) (Fast.combine rows185 (Fast.combine rows188 rows191))) (Fast.combine (Fast.combine rows194 (Fast.combine rows197 rows200)) (Fast.combine rows203 (Fast.combine rows206 rows209))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows212 (Fast.combine rows215 rows218)) (Fast.combine rows221 (Fast.combine rows224 rows227))) (Fast.combine (Fast.combine rows230 (Fast.combine rows233 rows236)) (Fast.combine rows239 (Fast.combine rows242 rows245)))) (Fast.combine (Fast.combine (Fast.combine rows248 (Fast.combine rows251 rows254)) (Fast.combine rows257 (Fast.combine rows260 rows263))) (Fast.combine (Fast.combine rows266 (Fast.combine rows269 rows272)) (Fast.combine rows275 (Fast.combine rows278 rows281))))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows284 rows287) (Fast.combine rows290 (Fast.combine rows293 rows296))) (Fast.combine (Fast.combine rows299 (Fast.combine rows302 rows305)) (Fast.combine rows308 (Fast.combine rows311 rows314)))) (Fast.combine (Fast.combine (Fast.combine rows317 (Fast.combine rows320 rows323)) (Fast.combine rows326 (Fast.combine rows329 rows332))) (Fast.combine (Fast.combine rows335 (Fast.combine rows338 rows341)) (Fast.combine rows344 (Fast.combine rows347 rows350))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows353 (Fast.combine rows356 rows359)) (Fast.combine rows362 (Fast.combine rows365 rows368))) (Fast.combine (Fast.combine rows371 (Fast.combine rows374 rows377)) (Fast.combine rows380 (Fast.combine rows383 rows386)))) (Fast.combine (Fast.combine (Fast.combine rows389 (Fast.combine rows392 rows395)) (Fast.combine rows398 (Fast.combine rows401 rows404))) (Fast.combine (Fast.combine rows407 (Fast.combine rows410 rows413)) (Fast.combine rows416 (Fast.combine rows419 rows422)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows425 (Fast.combine rows428 rows431)) (Fast.combine rows434 (Fast.combine rows437 rows440))) (Fast.combine (Fast.combine rows443 (Fast.combine rows446 rows449)) (Fast.combine rows452 (Fast.combine rows455 rows458)))) (Fast.combine (Fast.combine (Fast.combine rows461 (Fast.combine rows464 rows467)) (Fast.combine rows470 (Fast.combine rows473 rows476))) (Fast.combine (Fast.combine rows479 (Fast.combine rows482 rows485)) (Fast.combine rows488 (Fast.combine rows491 rows494))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows497 (Fast.combine rows500 rows503)) (Fast.combine rows506 (Fast.combine rows509 rows512))) (Fast.combine (Fast.combine rows515 (Fast.combine rows518 rows521)) (Fast.combine rows524 (Fast.combine rows527 rows530)))) (Fast.combine (Fast.combine (Fast.combine rows533 (Fast.combine rows536 rows539)) (Fast.combine rows542 (Fast.combine rows545 rows548))) (Fast.combine (Fast.combine rows551 (Fast.combine rows554 rows557)) (Fast.combine rows560 (Fast.combine rows563 rows566))))))))

end SphericalDesigns.Orbits.Degree113
