# 原文对照与证明路线

原文是 `reports/outputs/spherical-designs-proof.pdf`，此处的行号指工作区 `verification/paper` 下的修正版 TeX。主命题取自 `overview.tex` 第 45–52 行。该主命题的无条件 Lean 证明已通过[默认构建](Build.txt)和[递归公理审计](AuditMain.txt)。[进度记录](PROGRESS.md) 保存了修复经过，[工程说明](../README.md) 给出复现命令。

## 定理的含义

| 合并稿 | Lean 对应 |
|---|---|
| 每个整数 \(t\ge1\) | `t : ℤ` 与 `1 ≤ t`。用 `t.toNat` 编号。由 `Int.toNat_of_nonneg` 可还原原来的整数 |
| \(S^2\subset\mathbb R^3\) | `Ambient := EuclideanSpace ℝ (Fin 3)`，`Sphere2 := Metric.sphere (0 : Ambient) 1` |
| 恰有 \(N=(t+1)^2\) 个互异点 | `x : Fin ((t.toNat+1)^2) → Sphere2` 与 `Function.Injective x`。另有有限集形式 `PaperDesign` ，直接要求基数等于 \(N\) |
| 三元实多项式的球面限制 | `p : MvPolynomial (Fin 3) ℝ`。在三坐标上用 `MvPolynomial.eval` 求值。`totalDegree` 是总次数 |
| 每个总次数至多 \(t\) 的多项式 | 点族的存在量词在多项式的全称量词之前。含总次数等于 \(t\) 的边界和常数项 |
| 等权 | 每项权重相同。有限集形式用 `1 / (s.card : ℝ)`，编号形式可用 `1 / ((t : ℝ) + 1)^2` |
| \(d\sigma/(4\pi)\) | `area` 从标准三维欧氏体积的 `toSphere` 得到。`surfaceArea_total` 由三维球体体积及径向分解证明其总质量是 \(4\pi\)。`integral_normalizedArea` 给出对归一化面积积分与原文右端的等式 |

[Statement.lean](../SphericalDesigns/Statement.lean) 定义 `HasSquareDesign` 和 `ManuscriptClaim`。[Manuscript.lean](../SphericalDesigns/Manuscript.lean) 的 `hasSquareDesign_iff_paper` 用单射的像与有限集重编号互换两种表述。`manuscriptClaim_iff_paper` 处理正自然数与正整数之间的量词转换。[Printed.lean](../SphericalDesigns/Printed.lean) 证明了编号数的整数和实数表达式，给出可直接写原式的 `ExactTo.printed`。

[Restrictions.lean](../SphericalDesigns/Restrictions.lean) 将原文的 \(\mathcal P_t(S^2)\) 直接写为函数集合 `degreeRestrictions t`。每个元素有一个总次数不超过 \(t\) 的多项式代表，不要求代表唯一。`restriction_integrable` 对全体元素证明连续性和两种测度下的可积性。`hasSquareDesign_iff_restrictions` 以等价式给出同一有限集对整个函数空间的等权求积。`area_iso` 和 `normalized_iso` 分别证明通常面积和归一化面积在任意正交变换下保持。

[MainTheorem.lean](../SphericalDesigns/MainTheorem.lean) 的 `equal_weight_spherical_designs` 逐项写出总次数的整数界、点数给出的分母以及通常面积的积分。`spherical_designs_normalized` 直接量化原文的函数限制集合，基数以整数等式表述，右端使用概率面积。`paperDesign` 给出另一种有限集形式。三者共用 `manuscriptClaim`，其类型就是快照中定义的目标。

[AuditMain.lean](AuditMain.lean) 的首个 `example` 还把概述第一页的命题写成仅含 Mathlib 对象的类型。该处显式指定三维欧氏空间的单位球面、有限集的整数基数、函数的多项式代表、分母为实际基数的等权平均，以及从三维体积得到的面积测度。最后一个 `example` 按原文的五段和交叠点重新组合证明。

[CheckStatement.lean](CheckStatement.lean) 的 `example` 直接对每个实多项式求值，积分使用 \(\mathrm{ofReal}(1/(4\pi))\) 乘以 \(\mathrm{volume.toSphere}\) 所得的测度。该文件把存在量词的域一并打印出来，便于[查看编号和点数](CheckStatement.txt)。

[CheckIntegrability.lean](CheckIntegrability.lean) 从 `spherical_designs_normalized` 推出 `SphericalDesigns.ManuscriptChecks.exact_paper_statement_with_integrability`。它用 `area_univ` 将显式概率面积测度与 `normalizedArea` 识别为同一测度，再由 `restriction_integrable` 证明每个被积函数对该测度可积。其结论把 `Integrable` 与等权积分恒等式放在同一个全称量词之下，保证没有用到不可积函数积分的默认值。[类型和递归公理查询](CheckIntegrability.txt)可在默认构建后用 `lake env lean -s 196608 Docs/CheckIntegrability.lean` 复查。

### 球面测度的独立核对

[AreaParametrization](../SphericalDesigns/AreaParametrization.lean) 和 [SurfaceCoordinates](../SphericalDesigns/SurfaceCoordinates.lean) 进一步给出所有实值连续函数的积分公式。记
\[
 x(\theta,\varphi)=(\sin\theta\cos\varphi,\sin\theta\sin\varphi,\cos\theta).
\]
`surface_measure_formula` 证明
\[
 \int_{S^2}f\,d\mathrm{area}=
 \int_0^\pi\sin\theta\left(\int_0^{2\pi} f(x(\theta,\varphi))\,d\varphi\right)d\theta .
\]
`normalized_measure_formula` 在右边再乘以 \(1/(4\pi)\)。先将经度非零的正负频率积分消掉，再用 \(z=\cos\theta\) 对零频率代换。由水平坐标乘积等于 \(1-z^2\) 还原全部多项式。最后用 Stone–Weierstrass 定理及两个积分泛函的连续性推广到所有连续函数。该核对无需任何次数的设计存在性作前提。

## 次数覆盖

原文 `overview.tex` 第 54–68 行把 1–100 交给已发表结果。`A.tex` 第 28–36 行覆盖 101–256 共 156 次，`B.tex` 第 36–40 行覆盖 257–300 共 44 次，`C.tex` 第 51–60 行覆盖 301–999 共 699 次。三个附录合计 899 次。`main.tex` 第 46–51 行以 \(L\ge1000\) 和总次数至多 \(L-1\) 表述，故包含 \(t=999\)。这里的分段取不相交的区间，重叠点 999 归正文。

| \(t\) | \(L=t+1\) | 源文件及检查 |
|---|---|---|
| 1–9 | 2–10 | [FirstDegrees](../SphericalDesigns/FirstDegrees.lean) 列举九个 Lean 证明 |
| 10–125 | 11–126 | [Orbits.Through125](../SphericalDesigns/Orbits/Through125.lean)，逐次构造二面体轨道的矩方程，核验几何、雅可比及余项 |
| 126–998 | 127–999 | [Dense.Conclusion](../SphericalDesigns/Dense/Conclusion.lean) 的解析归结与 [Dense.allFinite](../SphericalDesigns/Dense/allFinite.lean) 汇集的每个 \(L\) 的整数检查 |
| 999 及以上 | 1000 及以上 | [UniformConclusion](../SphericalDesigns/UniformConclusion.lean)，同一套参数区间证明对无穷多网格有效 |

在有限段的主路线中，没有引用 Chen–Frommer–Lang 或者渐近存在性定理为公理。两个有限构造的分界分别在 9/10 和 125/126。`Span a b` 的右端是严格不等号，\(127\le L<1000\) 精确对应 \(126\le t\le998\)。同一行的起始点、线性化和运动全部使用相同的 \(t\)。

具体而言，附录 A 的前 25 次由轨道构造给出，后 131 次由反射双环构造给出。附录 B 的 44 次以及附录 C 的前 698 次也由反射双环构造给出，合计 \(131+44+698=873\) 次。[CheckBoundaries.lean](CheckBoundaries.lean) 直接调用各段的独立结果检查原文和本证明的所有交界。这里证明的是存在性，对替代构造不会另行断言原附录中每个数值初值的邻域都含有解。

## 从近似数据到精确解

所有范围的存在性都由 Lean 的实数等式给出。三个需要校正的构造分别在 [Orbits.Cube](../SphericalDesigns/Orbits/Cube.lean)、[Dense.Correction](../SphericalDesigns/Dense/Correction.lean) 和 [Motion.Joint](../SphericalDesigns/Motion/Joint.lean) 使用 `brouwer_fixed_point`。适用的非空紧凸集依次是系数盒、切向量闭球和纬向盒与运动闭球的乘积。该不动点定理的 [本地源码](../FixedPointTheorems/brouwer.lean) 通过立方体上的 Sperner 引理及紧凸集的同胚证明。每次应用均包含自映射和连续性证明。

## 低次轨道

[Orbits.Family](../SphericalDesigns/Orbits/Family.lean) 按各点的稳定子计算轨道大小。按是否还具有赤道反射对称性选取零个或一个极点，证明总基数和单射性。经度频率不是 \(2b\) 的倍数时，离散旋转直接消去该频率。其余实际方程按 \(2br+k\le t\) 取齐，反射消失的分量另证。零经度频率的纬向幂目标使用归一化高度分布 \(dz/2\)。

[Orbits.Correction](../SphericalDesigns/Orbits/Correction.lean) 证明在校正系数的长方体上存在真正的零点。候选中心与近似逆列只通过整数上、下界进入这个论证，每行都要通过。`Cfg.certified` 或 `Fast.finish` 将几何条件和全矩检查还原到 `HasSquareDesign`。完整分组的根在 `Orbits/Through*.lean`，其中 `Through025` 对 1–9 调用 `squareDesign_one_to_nine`。

## 中间有限段的替代构造

这一段没有使用附录 A–C 的结论作为输入。令 \(L=t+1\)。每个整数 \(127\le L\le999\) 都有一个 [Chart](../SphericalDesigns/Dense/Probe.lean)，包含北半球的若干层以及一个赤道多边形。常规层有两个正 \(q\) 边形，方位相差半步。当 \(q=13\) 时只有第一个多边形。南半球是北半球关于赤道的镜像。

1. [Seed](../SphericalDesigns/Dense/Seed.lean) 的 `Layout.card` 证明节点标签总数为 \(L^2\)。[Separation](../SphericalDesigns/Dense/Separation.lean) 分别检查同层、异层、赤道和跨半球的距离。[Shift](../SphericalDesigns/Dense/Shift.lean) 在真实球面上用指数映射移动节点，`Layout.shifted_inj` 证明整个许可闭球内不会发生重合。
2. 对经度阶 \(m\) 和径向偏移 \(k\) 用总次数 \(m+k\)。[Modes](../SphericalDesigns/Dense/Modes.lean) 选取 \(0<m+k\le t\) 且 \(k\) 偶的实分量，包含 \(m=0\) 的非常数模式。[Readout](../SphericalDesigns/Dense/Readout.lean) 将这些行识别成实际归一化球谐值及其沿两个单位切向量的导数。
3. 由 [Expansion](../SphericalDesigns/Dense/Expansion.lean) 得到频率 \(2i+p\) 的有限展开，其中 \(p\) 是 \(m\) 的奇偶性。偶类用余弦，奇类用正弦。检查的矩阵覆盖同一奇偶类内的连续阶组。零阶单独成组，消去只对零阶有问题的常数列。矩阵中加入的低次项在实际球谐上由消失矩控制，相关有限差分、自伴性与截断误差均在 `Dense` 中证明。[Native](../SphericalDesigns/Dense/Native.lean) 还原真实的连续梯度能量。
4. [Angles](../SphericalDesigns/Dense/Angles.lean) 对每个经度剩余类处理错相双环的和与差，赤道用 \(q\ge 2L\) 消除混叠。[Frame](../SphericalDesigns/Dense/Frame.lean) 的 `Ready.frame` 得到带正余量的真实导数下界。余量按层控制保留的首倍频。判定 \(100m=78q\) 的边界时，本构造在相应分界采用严格不等号，避免对同一剩余类重复分配正项。
5. [Swing](../SphericalDesigns/Dense/Swing.lean) 对每层 \(q<110\) 保留 \(m=q\)，直接求其两个相位的符号差，得到 `fee`。其余正阶在每个多边形上的测量范数不超过 \(16\cdot10^{-8}\)。每层最多四个多边形，共至多 271 层，总误差不超过 \(0.0002\|y\|\)。
6. [AxialCosine](../SphericalDesigns/Dense/AxialCosine.lean) 中的逐频率界为
   \[
   \left|\sum_j\cos(2i\theta_j)-2L^2 C_i\right|\le2\cdot10^{-10},
   \qquad C_i=\int_0^\pi \frac{\sin\theta\cos(2i\theta)}4\,d\theta.
   \]
   归一化面积投影为 \(\sin\theta\,d\theta/2\)，因此右侧比较目标是 \(2L^2 C_i\)。[AxialMean](../SphericalDesigns/Dense/AxialMean.lean) 用与常数模式的正交性证明零阶测试向量的面积平均为零。[AxialSize](../SphericalDesigns/Dense/AxialSize.lean) 用加法公式和无混叠经度求和证明余弦系数绝对值和至多 \(51200\|y\|\)。这给出纬向误差至多 \(0.0001\|y\|\)。
7. [Funds](../SphericalDesigns/Dense/Funds.lean) 与 [Correction](../SphericalDesigns/Dense/Correction.lean) 以导数的余量支付首倍频，用剩余下界控制上述两类误差和运动的二阶 Taylor 余项。对实际雅可比 \(J\) 用右逆 \(R=J^*(JJ^*)^{-1}\)。映射 \(w\mapsto-R(F(w)-Jw)\) 保持闭球。Brouwer 给出同一个不动点，应用 \(J\) 得 \(F(w)=0\)。
8. 不动点在实际 \(J^*\) 的像中。[Reflected](../SphericalDesigns/Dense/Reflected.lean) 用两种置换证明运动后的节点仍有两种反射对称性。[Exact](../SphericalDesigns/Dense/Exact.lean) 用经度反射消去虚部、南北反射消去奇 \(k\)，再由投影方程消去其余实部。最终 `harmonic_zero` 的条件只有 \(0<m+k\) 与 \(m+k\le t\) 对频率的限制。通过 `exact_of_harmonicResidual` 返回全部实多项式。

### 如何检查一个具体次数

快照说明特别提到 \(L=954\)。[Audit954.lean](Audit954.lean) 同时列出原快照的 `exists_distinct_zonal` 和新证明中的 `all_polynomials_953`。后者从 \(L=954\) 的两组完整证书、几何检查和校正论证得到一个含 910116 个点的有限集，对所有总次数至多 953 的三元多项式成立。两者分别构造点集，不要求点集相同。

以 \(t=126\) 为例，对应 \(L=127\)。[Q1270](../SphericalDesigns/Dense/Inputs/Q1270.lean) 和 [Q1271](../SphericalDesigns/Dense/Inputs/Q1271.lean) 分别提出两个奇偶组的数据和分解，包含所有行的 `verify_steps`、区间拼接、格式及增量核验。[C127](../SphericalDesigns/Dense/Charts/C127.lean) 把它们与同一个 `chart` 的经纬位置、点数、几何间距、费用、校正半径、三角列、多项式列及初始偶矩连接，证明 `C127.done : Completed 127`。对其他 \(L\) 使用相同接口。`Completed.design` 只对已经得到 `Completed (t+1)` 的实例可用。由 [Range](../SphericalDesigns/Dense/Range.lean) 中 `oneSpan` 与 `Span.append` 合成半开区间，不靠文件名推断覆盖。

[DenseReaders](../DenseReaders.lean) 的 elaborator 只产生整数字面量与数据构造子。无论生成器或解码器给出什么数，`by decide +kernel` 都必须在 Lean 内核中逐项核验命题。带符号整数的多项式编码采用逐项界证明唯一性，详见 [VerifiedDot.ZWord](../SphericalDesigns/VerifiedDot/ZWord.lean)、[Dense.Cuts](../SphericalDesigns/Dense/Cuts.lean) 及 [AxialCode](../SphericalDesigns/Dense/AxialCode.lean)。数值搜索、浮点分解和外部检验报告均无需作为证明前提。

[InspectCertificate.lean](InspectCertificate.lean) 另检最高的实例 \(L=999\)。由 `dim D = (D.L+1-D.p)/2` 的自然数除法，偶组有 500 行，奇组有 499 行。末行的半开区间分别为 \([499,500)\)、\([498,499)\)。`C999.even` 和 `C999.odd` 的左参数都是 `C999.chart`。`last_count` 把这一实例化成集合基数 998001、对整个 998 次限制空间成立的积分恒等式。

[AuditMain.lean](AuditMain.lean) 还对任意 \(127\le L\le999\) 检查两组行数分别为 \(\lfloor(L+1)/2\rfloor\) 和 \(\lfloor L/2\rfloor\)，合计为 \(L\)。共 873 个配置，按每个奇偶组的行号计共 491499 行。一个行号可能覆盖多个阶组。该文件从同一配置的两组证书导出每个 \(0\le m<L\) 的 `Covered`，其中同一分解必须对所有行列满足整数余项界，包含零阶的组必须只含零阶。

[ProofDependencies.lean](ProofDependencies.lean) 进一步核对实际证明项。整数主定理的公理查询遍历覆盖全部 447579 条形如 `Q1270.row0` 的具名矩阵行区间定理。它们覆盖 491499 个行号。两个计数的差别在于，一次检查可以处理多行。例如 `Q1270.row0` 检查区间 \([0,3)\)，`Q1271.row0` 检查区间 \([0,4)\)。[Core](../SphericalDesigns/Dense/Core.lean) 中的 `verify_steps` 证明该区间内每行检查成立，`During.trans` 以相同端点拼接，`to_total` 要求从零到维数的完整覆盖。实际访问的声明名用于复核，行覆盖本身由这些 Lean 定理证明。

### 中段整数行的核验原理

在一个奇偶组中取维数 \(d\)，同奇偶的经度阶组用端点 \(l,h\) 表示。对给定的行号 \(u\)，按顺序更新每组的外积和。[Ledger](../SphericalDesigns/Dense/Ledger.lean) 的 `transition` 证明每次累加后的结果都等于对该组按定义直接求和的结果。在 [Matrix](../SphericalDesigns/Dense/Matrix.lean) 中令 \(M_{ui}\) 是 `mat` 定义的整数矩阵元，令 \(G\) 是候选整数列向量 \(v_j\) 生成的 \(\sum_jv_jv_j^\top\)。每行必须满足
\[
  M_{ui}=2^{20}G_{ui}+2^{168}\mathbf 1_{u=i}+e_{ui},
  \qquad |e_{ui}|\le2^{155}\quad(0\le i<d).
\]
检查用整数 \(\sum_{i<d} e_{ui}(2^{256})^i\) 一次处理一行。不能仅从这个整数的值断定每个有符号系数都小，因为相邻位置可能发生借位。[Matrix](../SphericalDesigns/Dense/Matrix.lean) 的 `err_bound` 先独立证明 \(|e_{ui}|+2^{155}<2^{256}\)。[Bits](../SphericalDesigns/Dense/Bits.lean) 的 `Code.bound` 在此界下由整行判定还原逐项界，`verify_spec` 将它用于实际矩阵。

对于实向量 \(x\)，\(x^\top Gx\ge0\)，且 \(\|x\|_1^2\le512\|x\|_2^2\)。[Quadratic](../SphericalDesigns/Dense/Quadratic.lean) 的 `lower` 因而给出
\[
 \frac{x^\top Mx}{2^{164}}\ge
 16\|x\|_2^2-\frac{\|x\|_1^2}{512}
 \ge \frac1{40}\|x\|_1^2.
\]
这里既不要求候选列是精确 Cholesky 因子，也无须假设生成列的数值算法正确。[Cover](../SphericalDesigns/Dense/Cover.lean) 的 `Passed.covered` 保证对固定的 \(m\) 可以用同一组候选列处理所有 \(u,i\)，从而得到上式中的单个 \(G\)。

## 正文统一段

[UniformConclusion](../SphericalDesigns/UniformConclusion.lean) 中的 `squareDesign_from_999` 对每个自然数 \(t\ge999\) 直接给出 `HasSquareDesign t`。`paperDesign_from_999` 是对应的整数和有限集版本。这里 \(L=t+1\) 没有上界。

- **网格与几何**　[Window.Cover](../SphericalDesigns/Window/Cover.lean) 以 `has_grid` 为每个 \(L\ge1000\) 选择网格和参数格，证明格号小于 25。[Window.All](../SphericalDesigns/Window/All.lean) 用 25 个独立的 `full` 证明覆盖。`Fin 26` 的末项在本范围被严格不等式排除。真实参数盒引出的纬度和整数点数用于后续所有步。
- **纬向方程**　正文第 2–14 页对应 `Bridge`、`Multipliers`、`Projector`、`Forcing`、`Window`。对周期卷积、外部变量和端点脉冲先证明线性恒等式，再分别核验乘子、各源和伴随投影行的区间界。每格 513 行均检查。由 [Window.Regular](../SphericalDesigns/Window/Regular.lean) 的 `Context.regular` 证明齐次核为零，得到外部方程的精确解。由 [Window.Invariant](../SphericalDesigns/Window/Invariant.lean) 证明实际物理纬度的更新落在盒内。[Bridge.Output](../SphericalDesigns/Bridge/Output.lean) 的 `fixed_zonal` 在不动点处恢复真实余弦矩，截断只用于估计盒内包含。
- **经度阶 1–309**　对应正文第 15–30、40 页。低阶物理函数经频率区间的 Legendre 投影得到球 Bessel 展开。经过极区分配、成对采样、截断和积分还原，矩阵目标由有理数及整数区间核验。`Triangle.all_orders` 覆盖所有低阶，`Triangle.matrices` 还原 `Arc.Matrices`。拟议的三角因子和六组对偶列不需要浮点分解程序的正确性，分别检验整行残差、对称性和真实右端。`Dual.verified` 给出真实六阶贡献所需的全部条件。
- **经度阶从 310 开始**　对应正文第 31–38 页。[CapLedger](../SphericalDesigns/WindTail/CapLedger.lean) 给出单点代价及极区计数。[NativeCapSum](../SphericalDesigns/WindTail/NativeCapSum.lean) 对真实径向能量证明极区的带符号损失界。[AllSigned](../SphericalDesigns/WindTail/AllSigned.lean) 合并保留和遗漏部分。[Counts.HighFrame](../SphericalDesigns/Counts/HighFrame.lean) 把实际环计数和位置代入，高低两组按整数阶拼接。
- **同时校正**　[Motion.Correction](../SphericalDesigns/Motion/Correction.lean) 的 `self` 将运动半径从 0.085 控制到 0.084。[Motion.Joint](../SphericalDesigns/Motion/Joint.lean) 在纬向盒与运动闭球的乘积上证明连续性和自映射，取同一个 Brouwer 不动点。纬向方程和所有正经度阶方程在同一族点上成立，点数和分离界也应用于这族运动后的点。

### 高经度阶的极区扣减

原快照未闭合的两个文件在此处使用。令 \(m=r+2\ge310\) 且 \(m+k<L\)，以 \(D\) 表示 `nativeEnergy (r+1) k w`，以 \(w_c\) 表示组中心的 \(L\sin(y/L)\)。对未保留的组，有 \(|w_c|\le m/(144/125)\)。在 \(|w_c|\le m/(6/5)\) 的内区用代价 \(100(m/13)^2\)，其余用 4。对每个允许的实际位置，`priced_cap_site` 将该代价乘以真梯度平方 \(f\) 的结果控制在
\[
   \frac{108}{10^8}\frac{D}{m^2}.
\]
`cap_population` 从点数取整界和极区层数推出 \(\sum_j2\,\mathrm{pop}(j)\le6m^2\)。`signed_cap_sum` 在同一组的两位置取 \(f\) 的较大值，故允许两环点数不同。两式合并给出代价总和不超过 \(648D/10^8\)。`omitted_lower` 对原始带符号和使用这个数的负值作下界。保留部分下界为 \(1919D/10^6\)，因此 `all_signed_lower` 给出至少 \(191D/10^5\)。最后由真实位置和整数点数的证明供给这些引理的几何前提。`original954_upper` 是针对旧网格的另一个特例，统一段使用一般的 `signed_cap_sum`。

### 修正版误差符号

正文第 23 页，`main.tex` 第 607–618 行。设 \(0<\rho\le1\)。[SignedSamples](../SphericalDesigns/SignedSamples.lean) 证明
\[
 (W-\rho|W|)\|a\|^2-
 (|W|/\rho-W)\|e\|^2\le W\|a+e\|^2 .
\]
把 \(\|e\|^2\) 用修正版的加权 Cauchy–Schwarz 和 0.999、0.001 分配上界代入时，因 \(|W|/\rho-W\ge0\)，仍然必须扣除整项。[Arc.Signed](../SphericalDesigns/Arc/Signed.lean) 中 `Row.lower` 扣除各导数项，`Row.compare` 再扣除标量尾项。两者都允许 \(W<0\)。[CheckSigns](CheckSigns.lean) 的 `wrong_sign` 给出历史加号导致失败的数值反例，取 \(W=-1,\rho=1/2,a=0,e=1\)。

### 两极合并的额外因子

正文第 28 页，`main.tex` 第 711 行。若单端估计只给出同一系数 \(c\) 分别乘以 \(\sqrt{R_N}\) 和 \(\sqrt{R_S}\)，用独立留量合并需要
\[
 c(\sqrt{R_N}+\sqrt{R_S})\le\sqrt2\,c\sqrt{R_N+R_S}.
\]
单靠这两条估计与 \(c<0.03395\)，不能直接推得系数 0.034。[CheckSigns](CheckSigns.lean) 的 `separate_reserves` 用 \(c=0.03394\) 和两个单位留量验证这一点。这一例子只针对从标量界作出的推论，没有断言具体球谐估计本身失败。

[Dual.Margin](../SphericalDesigns/Dual/Margin.lean) 保留 \(\sqrt2\)。其中单端六列使用经整数核验的逐列上界，欧氏范数小于 0.03398。合并后的系数使用 0.049。若测试向量范数为 \(N\)，总留量为 \(R\)，采样能量为 \(E\)，由 \(0.0017N^2+R\le E\) 直接证明
\[
 0.049\sqrt R+
 \left(0.0012+10^{-12}+\frac{\sqrt3}{8}\cdot0.085^2\right)N
 \le0.084\sqrt E .
\]
因此对其余经度倍频可使用逐环指数衰减给出的 0.0012 上界。最终运动仍严格落在半径 0.085 以内。这里的 \(N\) 沿用 Lean 引理 `combined_radius` 的参数名称，与主定理中的点数无关。

## 逐段复查入口

下表列出另行编译的查询文件及其输出，共 40 项 `#print axioms`。所有查询的公理依赖均为 `propext`、`Classical.choice`、`Quot.sound` 的子集。每个文件中的 `example` 也会在运行相应命令时由 Lean 检查。完整主命题的 19 项审计见 [AuditMain](AuditMain.lean) 与[输出](AuditMain.txt)。

| 源码 | 输出 | 内容 |
|---|---|---|
| [CheckSigns](CheckSigns.lean) | [5 项](CheckSigns.txt) | 旧误差符号和独立留量的标量反例，以及本证明使用的估计 |
| [CheckBoundaries](CheckBoundaries.lean) | [2 项](CheckBoundaries.txt) | 逐一检查两套分段的交界，并独立证明所有整数 \(t\ge 998\) 的结论 |
| [Audit954](Audit954.lean) | [9 项](Audit954.txt) | 对照原快照的纬向结果和替代构造的 953 次全多项式结论 |
| [InspectCertificate](InspectCertificate.lean) | [9 项](InspectCertificate.txt) | 998 次的两组末行、同一配置与有限集 |
| [AuditUniform](AuditUniform.lean) | [15 项](AuditUniform.txt) | 极区修复、矩阵、纬向盒、双端合并及 999 次起的统一定理 |

运行命令见[工程说明](../README.md)的分段复核部分。查询输出记录了运行结果，数学证明在各文件及其导入的 Lean 源码中。
