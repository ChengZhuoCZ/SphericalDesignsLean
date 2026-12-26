import SphericalDesigns.Direct954.G00
import SphericalDesigns.Direct954.G01
import SphericalDesigns.Direct954.G02
import SphericalDesigns.Direct954.G03
import SphericalDesigns.Direct954.G04
import SphericalDesigns.Direct954.G05
import SphericalDesigns.Direct954.G06
import SphericalDesigns.Direct954.G07
import SphericalDesigns.Direct954.G08
import SphericalDesigns.Direct954.G09
import SphericalDesigns.Direct954.G10
import SphericalDesigns.Direct954.G11
import SphericalDesigns.Direct954.G12
import SphericalDesigns.Direct954.G13
import SphericalDesigns.Direct954.G14
import SphericalDesigns.Direct954.G15
import SphericalDesigns.Direct954.G16
import SphericalDesigns.Direct954.G17
import SphericalDesigns.Direct954.G18
import SphericalDesigns.Direct954.G19
import SphericalDesigns.Direct954.G20
import SphericalDesigns.Direct954.G21
import SphericalDesigns.Direct954.G22
import SphericalDesigns.Direct954.G23
import SphericalDesigns.Direct954.G24
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
set_option maxHeartbeats 1300000
theorem all_valid(n:Fin 250):valid n=true:=by
 fin_cases n
 · exact v0
 · exact v1
 · exact v2
 · exact v3
 · exact v4
 · exact v5
 · exact v6
 · exact v7
 · exact v8
 · exact v9
 · exact v10
 · exact v11
 · exact v12
 · exact v13
 · exact v14
 · exact v15
 · exact v16
 · exact v17
 · exact v18
 · exact v19
 · exact v20
 · exact v21
 · exact v22
 · exact v23
 · exact v24
 · exact v25
 · exact v26
 · exact v27
 · exact v28
 · exact v29
 · exact v30
 · exact v31
 · exact v32
 · exact v33
 · exact v34
 · exact v35
 · exact v36
 · exact v37
 · exact v38
 · exact v39
 · exact v40
 · exact v41
 · exact v42
 · exact v43
 · exact v44
 · exact v45
 · exact v46
 · exact v47
 · exact v48
 · exact v49
 · exact v50
 · exact v51
 · exact v52
 · exact v53
 · exact v54
 · exact v55
 · exact v56
 · exact v57
 · exact v58
 · exact v59
 · exact v60
 · exact v61
 · exact v62
 · exact v63
 · exact v64
 · exact v65
 · exact v66
 · exact v67
 · exact v68
 · exact v69
 · exact v70
 · exact v71
 · exact v72
 · exact v73
 · exact v74
 · exact v75
 · exact v76
 · exact v77
 · exact v78
 · exact v79
 · exact v80
 · exact v81
 · exact v82
 · exact v83
 · exact v84
 · exact v85
 · exact v86
 · exact v87
 · exact v88
 · exact v89
 · exact v90
 · exact v91
 · exact v92
 · exact v93
 · exact v94
 · exact v95
 · exact v96
 · exact v97
 · exact v98
 · exact v99
 · exact v100
 · exact v101
 · exact v102
 · exact v103
 · exact v104
 · exact v105
 · exact v106
 · exact v107
 · exact v108
 · exact v109
 · exact v110
 · exact v111
 · exact v112
 · exact v113
 · exact v114
 · exact v115
 · exact v116
 · exact v117
 · exact v118
 · exact v119
 · exact v120
 · exact v121
 · exact v122
 · exact v123
 · exact v124
 · exact v125
 · exact v126
 · exact v127
 · exact v128
 · exact v129
 · exact v130
 · exact v131
 · exact v132
 · exact v133
 · exact v134
 · exact v135
 · exact v136
 · exact v137
 · exact v138
 · exact v139
 · exact v140
 · exact v141
 · exact v142
 · exact v143
 · exact v144
 · exact v145
 · exact v146
 · exact v147
 · exact v148
 · exact v149
 · exact v150
 · exact v151
 · exact v152
 · exact v153
 · exact v154
 · exact v155
 · exact v156
 · exact v157
 · exact v158
 · exact v159
 · exact v160
 · exact v161
 · exact v162
 · exact v163
 · exact v164
 · exact v165
 · exact v166
 · exact v167
 · exact v168
 · exact v169
 · exact v170
 · exact v171
 · exact v172
 · exact v173
 · exact v174
 · exact v175
 · exact v176
 · exact v177
 · exact v178
 · exact v179
 · exact v180
 · exact v181
 · exact v182
 · exact v183
 · exact v184
 · exact v185
 · exact v186
 · exact v187
 · exact v188
 · exact v189
 · exact v190
 · exact v191
 · exact v192
 · exact v193
 · exact v194
 · exact v195
 · exact v196
 · exact v197
 · exact v198
 · exact v199
 · exact v200
 · exact v201
 · exact v202
 · exact v203
 · exact v204
 · exact v205
 · exact v206
 · exact v207
 · exact v208
 · exact v209
 · exact v210
 · exact v211
 · exact v212
 · exact v213
 · exact v214
 · exact v215
 · exact v216
 · exact v217
 · exact v218
 · exact v219
 · exact v220
 · exact v221
 · exact v222
 · exact v223
 · exact v224
 · exact v225
 · exact v226
 · exact v227
 · exact v228
 · exact v229
 · exact v230
 · exact v231
 · exact v232
 · exact v233
 · exact v234
 · exact v235
 · exact v236
 · exact v237
 · exact v238
 · exact v239
 · exact v240
 · exact v241
 · exact v242
 · exact v243
 · exact v244
 · exact v245
 · exact v246
 · exact v247
 · exact v248
 · exact v249
theorem all_exterior(n:Fin 250)(r c:Bool) :
 |(Operator.physCoeff (exteriorActual r c (Operator.realRatio 4)) ((n:ℤ)-125)).re-(center n r c:ℝ)/2^48|≤2/2^48 := approximate n (all_valid n) r c
#print axioms all_exterior
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
