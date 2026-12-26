import SphericalDesigns.Gram.Weights.Rows000
import SphericalDesigns.Gram.Weights.Rows001
import SphericalDesigns.Gram.Weights.Rows002
import SphericalDesigns.Gram.Weights.Rows003
import SphericalDesigns.Gram.Weights.Rows004
import SphericalDesigns.Gram.Weights.Rows005
import SphericalDesigns.Gram.Weights.Rows006
import SphericalDesigns.Gram.Weights.Rows007
import SphericalDesigns.Gram.Weights.Rows008
import SphericalDesigns.Gram.Weights.Rows009
import SphericalDesigns.Gram.Weights.Rows010
import SphericalDesigns.Gram.Weights.Rows011
import SphericalDesigns.Gram.Weights.Rows012
import SphericalDesigns.Gram.Weights.Rows013
import SphericalDesigns.Gram.Weights.Rows014
import SphericalDesigns.Gram.Weights.Rows015
import SphericalDesigns.Gram.Weights.Rows016
import SphericalDesigns.Gram.Weights.Rows017
import SphericalDesigns.Gram.Weights.Rows018
import SphericalDesigns.Gram.Weights.Rows019
import SphericalDesigns.Gram.Weights.Rows020
import SphericalDesigns.Gram.Weights.Rows021
import SphericalDesigns.Gram.Weights.Rows022
import SphericalDesigns.Gram.Weights.Rows023
import SphericalDesigns.Gram.Weights.Rows024
import SphericalDesigns.Gram.Weights.Rows025
import SphericalDesigns.Gram.Weights.Rows026
import SphericalDesigns.Gram.Weights.Rows027
import SphericalDesigns.Gram.Weights.Rows028
import SphericalDesigns.Gram.Weights.Rows029
import SphericalDesigns.Gram.Weights.Rows030
import SphericalDesigns.Gram.Weights.Rows031
import SphericalDesigns.Gram.Weights.Rows032
import SphericalDesigns.Gram.Weights.Rows033
import SphericalDesigns.Gram.Weights.Rows034
import SphericalDesigns.Gram.Weights.Rows035
import SphericalDesigns.Gram.Weights.Rows036
import SphericalDesigns.Gram.Weights.Rows037
import SphericalDesigns.Gram.Weights.Rows038
import SphericalDesigns.Gram.Weights.Rows039
import SphericalDesigns.Gram.Weights.Rows040
import SphericalDesigns.Gram.Weights.Rows041
import SphericalDesigns.Gram.Weights.Rows042
import SphericalDesigns.Gram.Weights.Rows043
import SphericalDesigns.Gram.Weights.Rows044
import SphericalDesigns.Gram.Weights.Rows045
import SphericalDesigns.Gram.Weights.Rows046
import SphericalDesigns.Gram.Weights.Rows047
import SphericalDesigns.Gram.Weights.Rows048
import SphericalDesigns.Gram.Weights.Rows049
import SphericalDesigns.Gram.Weights.Rows050
import SphericalDesigns.Gram.Weights.Rows051
import SphericalDesigns.Gram.Weights.Rows052
import SphericalDesigns.Gram.Weights.Rows053
import SphericalDesigns.Gram.Weights.Rows054
import SphericalDesigns.Gram.Weights.Rows055
import SphericalDesigns.Gram.Weights.Rows056
import SphericalDesigns.Gram.Weights.Rows057
import SphericalDesigns.Gram.Weights.Rows058
import SphericalDesigns.Gram.Weights.Rows059
import SphericalDesigns.Gram.Weights.Rows060
import SphericalDesigns.Gram.Weights.Rows061
import SphericalDesigns.Gram.Weights.Rows062
import SphericalDesigns.Gram.Weights.Rows063
import SphericalDesigns.Gram.Weights.Rows064
import SphericalDesigns.Gram.Weights.Rows065
import SphericalDesigns.Gram.Weights.Rows066
import SphericalDesigns.Gram.Weights.Rows067
import SphericalDesigns.Gram.Weights.Rows068
import SphericalDesigns.Gram.Weights.Rows069
import SphericalDesigns.Gram.Weights.Rows070
import SphericalDesigns.Gram.Weights.Rows071
import SphericalDesigns.Gram.Weights.Rows072
import SphericalDesigns.Gram.Weights.Rows073
import SphericalDesigns.Gram.Weights.Rows074
import SphericalDesigns.Gram.Weights.Rows075
import SphericalDesigns.Gram.Weights.Rows076
import SphericalDesigns.Gram.Weights.Rows077
import SphericalDesigns.Gram.Weights.Rows078
import SphericalDesigns.Gram.Weights.Rows079
import SphericalDesigns.Gram.Weights.Rows080
import SphericalDesigns.Gram.Weights.Rows081
import SphericalDesigns.Gram.Weights.Rows082
import SphericalDesigns.Gram.Weights.Rows083
import SphericalDesigns.Gram.Weights.Rows084
import SphericalDesigns.Gram.Weights.Rows085
import SphericalDesigns.Gram.Weights.Rows086
import SphericalDesigns.Gram.Weights.Rows087
import SphericalDesigns.Gram.Weights.Rows088
import SphericalDesigns.Gram.Weights.Rows089
import SphericalDesigns.Gram.Weights.Rows090
import SphericalDesigns.Gram.Weights.Rows091
import SphericalDesigns.Gram.Weights.Rows092
import SphericalDesigns.Gram.Weights.Rows093
import SphericalDesigns.Gram.Weights.Rows094
import SphericalDesigns.Gram.Weights.Rows095
import SphericalDesigns.Gram.Directory
namespace SphericalDesigns.Construction.Gram
noncomputable section
set_option maxHeartbeats 11000000
set_option maxRecDepth 65536
def rowBlocks : ℕ → Directory
  | 0 => Rows000.read
  | 1 => Rows001.read
  | 2 => Rows002.read
  | 3 => Rows003.read
  | 4 => Rows004.read
  | 5 => Rows005.read
  | 6 => Rows006.read
  | 7 => Rows007.read
  | 8 => Rows008.read
  | 9 => Rows009.read
  | 10 => Rows010.read
  | 11 => Rows011.read
  | 12 => Rows012.read
  | 13 => Rows013.read
  | 14 => Rows014.read
  | 15 => Rows015.read
  | 16 => Rows016.read
  | 17 => Rows017.read
  | 18 => Rows018.read
  | 19 => Rows019.read
  | 20 => Rows020.read
  | 21 => Rows021.read
  | 22 => Rows022.read
  | 23 => Rows023.read
  | 24 => Rows024.read
  | 25 => Rows025.read
  | 26 => Rows026.read
  | 27 => Rows027.read
  | 28 => Rows028.read
  | 29 => Rows029.read
  | 30 => Rows030.read
  | 31 => Rows031.read
  | 32 => Rows032.read
  | 33 => Rows033.read
  | 34 => Rows034.read
  | 35 => Rows035.read
  | 36 => Rows036.read
  | 37 => Rows037.read
  | 38 => Rows038.read
  | 39 => Rows039.read
  | 40 => Rows040.read
  | 41 => Rows041.read
  | 42 => Rows042.read
  | 43 => Rows043.read
  | 44 => Rows044.read
  | 45 => Rows045.read
  | 46 => Rows046.read
  | 47 => Rows047.read
  | 48 => Rows048.read
  | 49 => Rows049.read
  | 50 => Rows050.read
  | 51 => Rows051.read
  | 52 => Rows052.read
  | 53 => Rows053.read
  | 54 => Rows054.read
  | 55 => Rows055.read
  | 56 => Rows056.read
  | 57 => Rows057.read
  | 58 => Rows058.read
  | 59 => Rows059.read
  | 60 => Rows060.read
  | 61 => Rows061.read
  | 62 => Rows062.read
  | 63 => Rows063.read
  | 64 => Rows064.read
  | 65 => Rows065.read
  | 66 => Rows066.read
  | 67 => Rows067.read
  | 68 => Rows068.read
  | 69 => Rows069.read
  | 70 => Rows070.read
  | 71 => Rows071.read
  | 72 => Rows072.read
  | 73 => Rows073.read
  | 74 => Rows074.read
  | 75 => Rows075.read
  | 76 => Rows076.read
  | 77 => Rows077.read
  | 78 => Rows078.read
  | 79 => Rows079.read
  | 80 => Rows080.read
  | 81 => Rows081.read
  | 82 => Rows082.read
  | 83 => Rows083.read
  | 84 => Rows084.read
  | 85 => Rows085.read
  | 86 => Rows086.read
  | 87 => Rows087.read
  | 88 => Rows088.read
  | 89 => Rows089.read
  | 90 => Rows090.read
  | 91 => Rows091.read
  | 92 => Rows092.read
  | 93 => Rows093.read
  | 94 => Rows094.read
  | 95 => Rows095.read
  | _ => fun _ => default

def directory (i : ℕ) := rowBlocks (i/24) (i%24)
def entries := 2304

theorem blocks_ok (k : Fin 96) (j : Fin 24) : (rowBlocks k.val j.val).good := by
  fin_cases k
  · exact Rows000.verified j
  · exact Rows001.verified j
  · exact Rows002.verified j
  · exact Rows003.verified j
  · exact Rows004.verified j
  · exact Rows005.verified j
  · exact Rows006.verified j
  · exact Rows007.verified j
  · exact Rows008.verified j
  · exact Rows009.verified j
  · exact Rows010.verified j
  · exact Rows011.verified j
  · exact Rows012.verified j
  · exact Rows013.verified j
  · exact Rows014.verified j
  · exact Rows015.verified j
  · exact Rows016.verified j
  · exact Rows017.verified j
  · exact Rows018.verified j
  · exact Rows019.verified j
  · exact Rows020.verified j
  · exact Rows021.verified j
  · exact Rows022.verified j
  · exact Rows023.verified j
  · exact Rows024.verified j
  · exact Rows025.verified j
  · exact Rows026.verified j
  · exact Rows027.verified j
  · exact Rows028.verified j
  · exact Rows029.verified j
  · exact Rows030.verified j
  · exact Rows031.verified j
  · exact Rows032.verified j
  · exact Rows033.verified j
  · exact Rows034.verified j
  · exact Rows035.verified j
  · exact Rows036.verified j
  · exact Rows037.verified j
  · exact Rows038.verified j
  · exact Rows039.verified j
  · exact Rows040.verified j
  · exact Rows041.verified j
  · exact Rows042.verified j
  · exact Rows043.verified j
  · exact Rows044.verified j
  · exact Rows045.verified j
  · exact Rows046.verified j
  · exact Rows047.verified j
  · exact Rows048.verified j
  · exact Rows049.verified j
  · exact Rows050.verified j
  · exact Rows051.verified j
  · exact Rows052.verified j
  · exact Rows053.verified j
  · exact Rows054.verified j
  · exact Rows055.verified j
  · exact Rows056.verified j
  · exact Rows057.verified j
  · exact Rows058.verified j
  · exact Rows059.verified j
  · exact Rows060.verified j
  · exact Rows061.verified j
  · exact Rows062.verified j
  · exact Rows063.verified j
  · exact Rows064.verified j
  · exact Rows065.verified j
  · exact Rows066.verified j
  · exact Rows067.verified j
  · exact Rows068.verified j
  · exact Rows069.verified j
  · exact Rows070.verified j
  · exact Rows071.verified j
  · exact Rows072.verified j
  · exact Rows073.verified j
  · exact Rows074.verified j
  · exact Rows075.verified j
  · exact Rows076.verified j
  · exact Rows077.verified j
  · exact Rows078.verified j
  · exact Rows079.verified j
  · exact Rows080.verified j
  · exact Rows081.verified j
  · exact Rows082.verified j
  · exact Rows083.verified j
  · exact Rows084.verified j
  · exact Rows085.verified j
  · exact Rows086.verified j
  · exact Rows087.verified j
  · exact Rows088.verified j
  · exact Rows089.verified j
  · exact Rows090.verified j
  · exact Rows091.verified j
  · exact Rows092.verified j
  · exact Rows093.verified j
  · exact Rows094.verified j
  · exact Rows095.verified j

theorem directory_ok (i : ℕ) (h : i < entries) : (directory i).good := by
  unfold entries at h
  exact blocks_ok ⟨i/24,by omega⟩ ⟨i%24,by omega⟩

end
end SphericalDesigns.Construction.Gram
