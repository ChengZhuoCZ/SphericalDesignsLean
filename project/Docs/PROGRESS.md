# 合并稿形式化进度

本目录承接 `source-snapshot-de13e780/project`。保留所有原始材料，原文件可在同级的 `../snapshot.zip` 中逐一核对。没有从 `finite-audit` 合并同名模块。工作日志和本地 Lean 工具链放在本项目 `.work`，构建目录为 `.lake`。

## 最终状态

**2026-12-24 20:11 UTC，全称主定理、默认构建和公理审计均通过。** [主定理](../SphericalDesigns/MainTheorem.lean) 对每个正整数成立，证明链中没有未决的数学或证书条件。1–125、126–998 和 999 以上的三个入口分别为 `squareDesign_through_125`、`squareDesign_middle`、`squareDesign_from_999`。中段 1746 个奇偶组、873 个配置和 17 个区间全部完成。原始证明和替代证明的对应关系见 [原文对照](Manuscript.md)。

复现命令见 [工程说明](../README.md)。本次 [默认构建](Build.txt) 共 22205 个任务，使用分批编译的上游模块。另有 [存在量词和面积测度核对](CheckStatement.txt) 和 [19 项公理审计](AuditMain.txt)。下文各时间点的未完成状态均为过程记录。

**2026-12-25 07:59 UTC，逐模块内核复核已通过。** [重放表](Replay.txt)覆盖全部 18918 个默认入口内的本地模块，重放了 1552922 个声明，含 1510039 条定理。另计 101 个编译实现，已逐项核对。以全部本地定理为起点的[公理查询](ProofDependencies.txt)所得并集仍只有三条标准公理。方法和范围见[独立复核说明](Replay.md)。

## 2026-12-24 UTC

- 02:59 已读快照说明、Lean 4.24.0 工具链文件和依赖清单。Mathlib 锁定在 `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`。本机预装版本不同，另在工作树中配置所需版本。对每个依赖解包后独立计算 git tree，与本机 git 提交记录的 tree 比对。
- 03:00 核对 `reports/outputs/spherical-designs-proof.pdf` 和 `verification/spherical-designs-proof.pdf` 的 SHA-256 均为 `e8c7e7acffa65d3884f32f32c700c7a374c10824e3cda3586a0d31ae919c6b4c`。连同 `verification/paper/overview.tex` 阅读主命题。现有 `SphericalDesigns.ManuscriptClaim` 是目标的定义。它要求每个正自然数 t 都有一族由 Fin ((t+1)^2) 编号的单位球面点，编号映射单射，并对每个三元实多项式 p 满足 totalDegree ≤ t 时的等权积分恒等式。面积取自欧氏体积的 toSphere，按总质量归一化。
- 03:02 补登已有的 SpinShell 库。删除 CapLedger 中不用的 StaggeredYoung 导入。初检现有项目和 SpinShell 没有发现新公理、占位证明或原生判定调用。仍需构建和公理审计。

### 接续时的核验范围

| 范围 | 原文 | 核验重点 |
|---|---|---|
| 1–100 | Chen, Frommer 和 Lang 第 4 节 | 已有 1–9 的无条件候选证明，其余需要独立证明 |
| 101–256 | 附录 A | 对称约化、逐阶残差、矩阵证书、校正与分离 |
| 257–300 | 附录 B | 配对环、逐阶矩阵核验及非线性步骤 |
| 301–999 | 附录 C | 整数种子不能代替谱下界与精确解。不能使用日志和外部浮点断言 |
| t ≥ 999 | 正文 L=t+1 ≥ 1000 | 纬向盒、经向 1–309 的修正符号、高阶保留与遗漏项、联合不动点与分离 |

999 被两个范围同时覆盖。已有 Ranges 的分派把 999 分给正文。分派本身不证明任何次数的存在。L=954 属于 t=953，必须区分仅纬向矩与全部球谐矩。

### 编译记录

接续时尚无全称证明。下列记录反映各时间点的实际状态，构建和审计的后续结果按时间追加。

- 03:03 Lean 4.24.0（797c613eb9b6d4ec95db23e3e00af9ac6657f24b）安装包经发布散列核对。九个依赖 tree 核对成功。编译 Ranges，随后按本树导入获取并解包 3267 个依赖缓存文件。
- 03:08 Manuscript 中从三维单位球的体积推出面积 4π，并证明整数次数与有限集原文命题等价。FirstDegrees 整合 1–9，原文式逐个次数均已证明。Docs/AuditContinuation.lean 初轮审计归一化、1–9 和 signed_taylor_sample_lower 均仅见 propext、Classical.choice、Quot.sound。
- 03:10 将通用经度定义与相位定理移到 PolygonAngles 和 PolygonPhase，原名、命名空间和定义体保持不变。分别在 Box954 和经度证明导入，避免让通用经度计算依赖 954 的大型纬向证书。IsolatedRealEnergy、Longitude.Rules 和 Longitude.Keys 通过。后两者引入对应第 16–17 页的系数表，验证半周并列、最近别名、第二别名、尾部取整的逐项比较。
- 03:12 合并稿正文高阶保留项 MeridianFrame 从源码重编成功。CapLedger 原第 59 行 sin_le 的分母常数未约束，已显式指定为 h/(4L)。cap_population 与 priced_cap_site 现已编译通过，只有三条标准公理。附录 C 全 699 个原始种子的 AllCSeeds 已重编，结论是几何与分离。
- 03:18 修复 NativeCapSum 的命名空间歧义和 Fin 值比较。original954_upper 和 signed_cap_sum 经 Lean 编译，公理仅三项。signed_cap_sum 给出极区惩罚上界 648 / 10^8 倍径向能量。新增通用经度证明 Longitude.Bin、Polygon、Group、Loss，覆盖单环、错开半格的配对环、允许不等点数的第 40 层、去均值与未去均值的两类真实采样和。
- 03:23 WindTail.Populations 通过。对满足取整误差条件的点数序列，在 m ≥ 310 且 m/w ≤ 1.2 的部分证明 q > 1.478w 和 0.997 ≤ 4q/(hw) ≤ 1.003。形如 RingCounts 的条件仍需由具体点数构造满足。
- 03:24 默认 lake build 全部 4601 个任务成功。KeptPrices 验证原文第 31 页保留环的频率划分与四个系数，含半周并列。
- 03:26 AllSigned 经 Lake 编译成功。对 L ≥ 950 及规定网格，若实际两个纬度满足 SiteBounds，点数满足 RingCounts，则每个 310 ≤ m ≤ m+k < L 的 nativeRow 在全物理区上的和至少为 0.00191 倍 nativeEnergy。包括全部原始带符号项，未假定被舍项非负。尚需接入多阶叠加、低阶及联合校正。
- 03:28 核对 verification/uniform/bridge/fixed.txt 的 25 行点数与 Transition.Mass.originalMassRows 前 25 行一致。第 26 行单列处理 L=954。
- 03:31 新增 Counts.Parameters、Nominal、Caps、Rounding。证明 L ≥ 950 的网格覆盖、名义质量前缀闭式、总和 L² 和端点反射。通过正弦三次余项和整数行检验，直接推得两端第 21 个前缀的绝对误差 < 4.5，无需外部浮点日志。选定奇偶性的实数取整给出 d=21 误差 ≤ 5.5、d>21 误差 ≤ 2，并允许 j=40 唯一内点奇数。AllSigned 审计和前面各项均仅三条标准公理。
- 03:33 Counts.Population 证明前缀差为正、两个多边形的确切点数、总和、错相、奇数情形与 RingCounts。Grid.signed_bound 实例化点数条件。
- 03:35 Longitude.Orders 与 Form 验证从全部非零经度阶实余弦、正弦测试向量到复坐标的换序、2 倍系数和能量恒等式。FrameGrid.lower 直接给出全阶真实采样和的下界，并显式保留低阶未决项。
- 03:38 Counts.Cells 和 Windows 将物理点数与 Transition.Geom 的表接通，对 d ≥ 125 使用正弦在半球内单调性。certified_windows 检查全部 26×126 格，推出 d ≥ 45 的 0.0102、0.055 界和 d=40 的 0.62 界。表内条件成立不意味着纬向不动点已落入这些表。
- 03:44 Counts.Ordinates、Margins、Spacing、Cloud 已验证首个单环、常规等数错相双环、奇数不等环的纬度选择。证明两方向的 q < 4L sin θ 与任意不同点的弦长 > 1/(2L)。对盒内任意真实输入和长度 ≤ 0.085/L 的逐点切向量，球面指数映射保持单射。结论覆盖 L ≥ 950，未附加球谐矩为零的假设。
- 03:46 Counts.HighFrame 构建成功。high_cloud 量化所有 L ≥ 950，包含非空实盒、准确点数、分离以及仅含 m ≥ 310 阶测试向量的真实非零阶采样下界。with_low_terms 保留一般向量中 m < 310 的带符号项。Docs/AuditContinuation.lean 新增这些结果的 #print axioms，经检查仅 propext、Classical.choice、Quot.sound。全部次数的主定理仍未证明。
- 03:50 重编 954 的第一批独立依赖共 6344 个任务通过，仍有另一批数值证书与根模块未完。新有限段路线采用偶数阶旋转和镜像对称的笛卡尔矩方程。scripts/orbits/search.py 搜到 10–100 全 91 个次数的浮点初值（仅作候选）。计划在核内验证每个方程、定点和分离，当前尚未据此增加次数。
- 03:56 新增 Orbits.Modes、Arc、Node、LocalSum、Family。from_equations 把总次数限制转换成 2br+k ≤ t 且在赤道反射时 k 为偶数的实多项式矩方程。证明对称展开、点数、互异性、极点以及没有遗漏的次数。Family 是条件定理，后续将核验具体方程。
- 04:01 Orbits.Taylor、Cube、Correction 通过。correct 对零均值方程使用矩形近似逆，将中心残差、一次项误差、二次项误差各估计为 1/4。实际矩阵仍待计算并在核内验证。
- 04:01 lake build SphericalDesigns.Box954.ZonalExistence SphericalDesigns.Box954.OrderFrameSlices 全 8541 个任务成功。exists_distinct_zonal、actual_frame_suffices、from_radial_and_six 仍需区分，后两者为条件定理。exists_distinct_zonal 的公理为三条标准公理。
- 04:09 VerifiedDot.Radix、Product、Mask、Signed 已编译，证明带偏置的整数点积可由大整数乘积的中间位精确读取。检查字位界和低位无进位，冻结坐标被强制置零。运算交给内核的自然数原语。
- 04:12 Orbits.Integers、Data 已编译。对以整数 S 缩放的中心，证明每个矩及两个偏导数的整数化公式，统一分母为 S^k (S²)^(br) S^r。按次数和对称性自动列方程并证明覆盖。scripts/orbits/refine.py 开始输出有限段的整数初值和校正列，暂存 .work/integer。数值方法独立于证明。
- 04:17 Orbits.Geometry、Residual、Jacobian、Linear、Certified 全部编译通过。Cfg.certified 合并几何、全部方程、中心残差、二阶控制与全部线性误差，结论为 HasSquareDesign。几何利用先纬度后弧参数的排序，将严格分离归结到相邻代表的整数不等式。保证赤道坐标和镜面坐标不动。
- 04:18 新的无条件次数 10、11、12、15 由 Lake 构建通过，25 由 lean 单独编译通过。Docs/AuditOrbits.lean 核对 Cfg.certified、packed_exact、10、11、12、15 均只含三条标准公理。当前数值候选覆盖 10–100，尚需严格区分已生成和已核对。当前逐项核内检查第 25 次约 25 秒，较高次数需优化。
- 04:20 修复合并多块时统一化递归过深。改用 Cfg.Checked 和 Checked.combine，用计算过的块覆盖区间。第 10–25 次独立证明经 Lake 构建成功。04:21 Orbits.Through025 及 paperDesign_through_25 编译通过并审计，只有 propext、Classical.choice、Quot.sound。第 1–25 次现为连续无条件区间。
- 04:25 新增 Orbits.Literals 的 packedNat% 记号，只展开为候选 Nat 字面量，不生成命题或证明。第 100 次的两行通过内核试验，仍需完整 560 行。Fast.Core、Product、Power 已分别证明新读表、自然数比较和带符号幂的等式。耗时和内存是较大证书的主要障碍，正在改进。
- 04:30 Fast.Signs、Numbers、Check 推出用自然数累积正负项的第二份完整检查器。Fast.finish 的假设仍是几何检查与覆盖全部行的有限块。04:32 第 26–40 次独立证明完成 Lake 构建，Fast.Recurrence 另证切比雪夫值与导数的联合递推。
- 04:33 Orbits.Through040、04:39 Orbits.Through060 编译成功，paperDesign_through_60 的公理仅三项。41 起使用 Fast.Band 固定经度谐波阶，核对每行和原枚举一致。
- 04:43 Box954.HighCounts、HighSites、HighForm 构建通过。原点数、相位和 504 组实际角度满足统一条件，南半球 d≥45 交换两环的全局角度顺序，对称的 signedRow 不变。High.lower 使用物理 adjoint 的 actualFrame，High.high_only 给出 .00191 的高阶下界。还缺所有低阶下界与六个列的对偶控制。有限段从 71 起拆分独立证明文件以限制内存。
- 04:48 Box954.SixOrder、LowCriterion 全 9062 个任务通过。对实际向量把前六个主项精确分阶。High.from_low 将 953 次设计的充分条件归结为每个纬度盒点上 1–309 阶带符号下界和 13、15、24、34、42、50 阶的六个对偶界，未断言这组条件已经满足。Docs/Audit954.lean 查询仅见 propext、Classical.choice、Quot.sound。
- 04:50 73 次拆分重编完成，74、75 次也通过。附录 A 区间开始试算，101–120 已搜得新的近似中心，全部使用偶数阶旋转，中心仅作证书输入。
- 04:53 第 72 次完整单文件已验证。新增 Low.Integration，依据原文第 18、19 页把已证明的格点采样定理积分到中间区间，位移 ≤0.026。
- 04:58 Low.Regions、Copies、Prices、Displacement、Sampling 构建成功。证明两种起始层 110、214 的遗漏副本损失，对 L≥1000 从取整点数证明 100m ≤22q 和窗权重界，核内重查各表远区并推出实际位移 ≤0.026。scalar 量化所有允许的实三角多项式，并对剪裁到赤道的空中心区间另作处理。954 的 504 组未满足原文 n≥528，不能直接挪用 214+304 的分配。
- 05:00 第 76–79、81–83、101、103 次单项的 Lake 构建已经通过。新证明不依赖原文附录 A 的浮点数或程序输出。第 80 次仍在构建。
- 05:02 重跑 lake build SphericalDesigns.Orbits.Through080 全 3468 个任务通过。Docs/AuditOrbits.lean 审计 paperDesign_through_80 及单独的 101、103 次均只含 propext、Classical.choice、Quot.sound。根模块改为导入 Through080。
- 05:03 Low.Channels、Allocation、Form 全部构建通过。实单阶使用光滑延拓的东向分量（含 m=1），证明带宽、能量与真实展开系数的归一化、极区与中央分摊、含符号的全和 assigned。计入两端覆盖的结果，没有假设近端负项非负。
- 05:07 Low.Scale、Poles、Overlap、LocalEstimate 证明原文 x 与实际局部坐标 y 的比例界、G 和 V 的能量比较、通过赤道的两组积分重合时的扣减。to_score 中仍有 ArcTest，要求式 (7) 的两端下界和范数上界。
- 05:12 Low.Components 与 Low.Frame 已编译。把带符号复数平方拆为实部和虚部，证明两端收益和六列预算所需的留量之和。frame 把 L≥1000 的全部实测试向量的 .0017 梯度下界归结为 1–309 的实单阶 PolarTests。不能把这个归结视为无条件梯度下界。Bessel.Bands 的频率区间倍数与积分界已通过。候选初值扩展到第 150 次，第 84、107、109 次单项已经构建。
- 05:24 Bessel.Bound、Transform、Jets、Origin、Basis、Vanishing、Expansion、Ledger 通过 Lake。用 sinc 对应的有限频率区间给出对偶泛函，证明它在两个极点给出真实的 G，导数恒等式含南极的方向符号。由零点消失阶推导勒让德系数消失；由有限投影的正交性推出截断平方和上界，并把式 (7) 中两类范数成本接入 Low.ArcTest。此时式 (7) 的主体采样比较仍未证明。候选数值已精化到 120，部分 121–150，仍以各次 Lean 检查为准。
- 05:34 Bessel.Projection、Oscillation、Flux、Weighted 用有限正交投影与相邻频率通量推导余项上界，避开了原文第 24 页的复轮廓换序。Truncation 在 r=9/5、T=1560 和 1830 时核内验证 exp 常数取整和有理幂，预留 15 阶导数后误差平方 ≤10⁻¹⁰²。Kernel、Fields、Magnitude、Taylor、Arc 通过，得到全部实际 G、V 归一化导数估计及真实目标与有限展开积分间 ≤10⁻³⁵ 乘以 size 的差额。Docs/AuditBessel.lean 的 18 项结果只见三条标准公理。有限段 81–91、101–103、107、109、111 的独立目标已通过构建，剩余证书分批继续。
- 05:40 Bessel.Recursion、Equation、Integrals、DerivativeGram、Quadratic 已通过。初值、导数、Wronskian、三条对角/邻接积分、边界项、v=Bx 及有限二次型恒等式均由实函数积分推导；最高阶 I¹ 和 I³ 的零近似误差不超过 10⁻⁸⁸。核对盒表时发现 X 是以两端各自向内方向记录，早先的 Counts.InCells 若直接使用全局 X，南端会不匹配，已引入 orientedX 和绝对值、平方的不变性，正在从该变动重编。现有 26×126 表是拓宽的过渡盒，正文的 25×129 原始表还需在核内核对包含关系。
- 05:48 南端坐标修正后到 Bessel.Quadratic 重建成功，28 项 Docs/AuditBessel.lean 审计均只有 propext、Classical.choice、Quot.sound。Arc.Power、Range、TaylorRow、Signed 证明两点平均与归一化半差的递推区间、乘子和截断误差代入第 23 页带符号下界；无论 W 符号如何均扣减导数与标量惩罚。Arc.Forms、Residual、Blend、Allocation 已证明有限矩阵与样本下界相等，绝对残差行和足以控制 Cholesky 证书，按 1/m² 线性插值可复用同组端点检查。comparison 的具体前提仍为各层真实采样比较 LocalLower、预算 Valid 与矩阵 Adequate，未视为 (7) 已证。单次新增成功目标含 92、104、106、123。
- 05:59 Arc.Coordinates、Physical、Tariff、Criterion、Source、Cells、Masses 构建成功。证明用组中心统一作参考时相对乘数误差 ≤.001。第 40 层取带符号乘积的较小值，单环无半差。all_orders 将所有低阶真实应用归结为逐阶的 Valid、Covers 和 MatrixTest，三项仍须验证。scripts/arc/source.py 将 25×129 的原始盒和 25×21 固定点数转成整数字面量，Lean 内核分别验证表长、包含、对称和点数一致。uniform_nonempty 给出非空性，local_box 处理以任意一极为准的计算，mass_interval 证明原文第 22 页的质量上下界，含越过赤道的 d<304。
- 06:00 Docs/AuditArc.lean 共 22 项，无三条标准公理以外的依赖。
- 06:04 Arc.Limits、Cutoffs、Rounding、CheckCells、Rescale 编译成功。scripts/arc/geometry.py 生成 304 个候选层。内核逐个检查 31 阶有理正弦多项式和 10⁻¹⁵ 余项条件、整数下界上取整、上界下取整，以及各层 25 个盒的中心和半宽平方测试（总计 7600 次）。第 40 层半宽和中点的附加调整已纳入 α 倍数端点检查。仍需把半宽平方测试应用于实际站点。
- 06:08 Arc.Reduction、HalfWidth、Endpoints 编译通过。station_box 为任意合法的两端坐标和全部 d<304 给出可直接应用到物理行的 Fits。由两站中点和半距证明奇偶不等分的情形，未假设两端点数相同。新单次通过 93、94、125。
- 06:15 Arc.Populations、Rates、Choice、Factors、Weights、Scalar 已编译。每个层的两环点数范围、所有近别名和罚项的百万分之一整数规则经核验。按照物理阶组穷举取最小，远区捷径由模距离证明。真实权重在单独范围内，第 45 层起的东向项额外与合并范围相交，适用于所有阶。负系数乘上界，正系数乘下界。新通过的单次包含 95、105、110、127，101–112 目前均有已编译的单次结果。
- 06:21 Arc.Plans、Budget、Charge、Tail、Validated、Uniform 完成 Lake 构建。对任意实际阶组，plan_covers 覆盖两端全部样本，valid_plan 核验 ρ 截断至 [.001,1] 后的每个行规则与总费用。实数证明每行 ≤ 8·10⁻¹²，乘以最多 1216 行仍小于 10⁻⁸。order_lower 已去除原先的几何与预算条件，包含对偶留量的一般形式。uniform_frame 和 uniform_cloud 仍有 Matrices 这一未证条件（对各阶组端点的有限矩阵），这两条不代表梯度下界已证。后续还须证明第 28–30 页初始误差项和纬向不动点，最后完成联合校正。
- 06:22 Docs/AuditArc.lean 全 43 个查询未见三条标准公理以外的依赖。115、119 两次也各自通过。
- 06:37 Enclosure.Energy、Stability、Trigonometry、Doubling、Bessel、Integer 已编译。用归一化二次型和最大值原理得残差稳定性上界 2(N+1)²ε。初值用 119 阶整数泰勒多项式、11 次倍角，误差 ≤10⁻¹⁰⁴。投影通量推出 J₂₄₀₀ 误差 ≤10⁻¹⁰⁰。VerifiedDot.Stripes、Index、Gap 和 Enclosure.Packed 通过字位证明并行检查所有 2399 条残差不等式。scripts/arc/bessel.py、locations.py 只提出候选。Enclosure.Tables 共 320 组 0..2400 的值均通过内核验证，精度 ≤10⁻⁸⁰，含 304 个采样点、4 个积分端点和 12 个对偶中心（单环重复）。第 96、97、114、129 次也已独立编译。
- 06:48 Enclosure.JetCheck、Rows、Literal、Jets 及 80 个 Batch 已由 Lake 构建。320 个位置每处 15 阶导数整表，k≤2160，all_derivatives 给出绝对误差 ≤10⁻⁷⁸。wideNat% 只把候选文本读成 Nat 字面量，证明由内核检查逐位残差。Docs/AuditEnclosure.lean 中 19 项 #print axioms 仅三条标准公理。已接入根。第 98、99 次各自通过。
- 06:49 Moments.Bounds、Recurrence、Stability、Integer 已通过。用相同奇偶的 k=i+2j 和邻接的 k+1 对积分表的差分逐行估计。统一用 2160 的起始零近似，共同分母 2·10²⁰¹。IntegerCheck.model 将整数残差转成真实递推误差，Model.one 和 Model.deriv 分别给出 10⁻⁵⁵ 与 2·10⁻⁴¹ 的误差上界，尚需四个端点逐表验证 IntegerCheck。
- 06:56 Orbits.Through100 经 Lake 构建完成并接入默认根，paperDesign_through_100 (t : ℤ) (lo : 1 ≤ t) (hi : t ≤ 100) : PaperDesign t.toNat 通过 Docs/AuditOrbits.lean 的公理检查，仅 propext、Classical.choice、Quot.sound。第 101–115 次有独立结果，Through120 待 116–118、120。
- 07:04 VerifiedDot.ZWord、ZIndex、Down 和 Moments.Words、Sizes、Wronskian、Horizontal、Pieces、Components、Precision、Target 构建成功。每 768 位存一项，有符号整行编码在证明绝对值界后有唯一性，所有计算仅依赖自然数和整数运算。两端点乘子采用 10⁵ 分母。检查四个分组的符号、B² 和物理阶平方后，rhs_precision 得目标矩阵逐项绝对误差 ≤10⁻³²。scripts/arc/moments.py 和 pieces.py 生成第 24 页全部整数候选，T=1340、1560 的整表和相邻块衔接已核验，1640、1830 仍在编译。
- 07:09 Moments.Tables 经 Lake 构建，四个端点全部核验。共 4 × 2161 行，每行 i 对 k=i,i+2,…,≤2160 的两分量均验证，并由目标公式组装。Docs/AuditMoments.lean 中 25 个 #print axioms 只见三条标准公理。已接入根。第 131、135、139 次各自通过。
- 07:11 Gram.Rational、Bound、Coefficients、Columns、Sample 已编译。给出每个权重、标量、导数、名义样本及其向下取整的误差上界。采样存储用 10⁻⁴⁸ 网格，单项绝对误差 ≤3·10⁻⁴⁸。矩阵证书及其应用尚未闭合。
- 07:22 Gram.Packed、Channels、Error、Bank 与 Samples 通过 Lake。304 层 × 两方向 × 17 列的整数候选经内核检查，所有 0 ≤ k ≤ 2160 的样本均由已证导数表推出。Spec.precision 给出单位矩阵项的误差上界 5·10⁻¹⁶。已接入根，Docs/AuditGram.lean 中 16 个查询仅见三条标准公理。此处只证明采样表和计算误差，尚未得正定性。
- 07:33 Gram.Support、Bounded、Sheets、Patch 通过。逐层检查取整后各列从指定位置起为零，真函数仍有取整误差。证明权重分拆与合并对全宽 768 位分项编码整数矩阵有效。scripts/arc/deltas.py 提供 59 批共 84920 个上三角行候选，没有把外部结果当作证明。
- 07:38 Gram.Quotes、Directory、Index 构建成功。2282 个不同的有理数乘子、归一化和末次取整行通过内核检查，分组的具体选择仍在检查中。首批精确大整数乘积的测试用内核通过，正在改进检查效率。新增单次 116、139、143 编译通过。
- 07:43 Gram.Entry 与 Flat 构建。entryNat% 仅复用候选自然数字面量，展开后的列表须由内核比较至原 bank 和 patch.w 完全相同。List 的移位、乘积、截短和逐行拼接等价已证。
- 07:45 scripts/arc/patches.py 生成 59 组逐行整数等式。P008 已完整通过。包含 48 层、最长 1996 项的 P050 已通过原输入及前 36 行的核验。其余分批继续，不以抽查代替整表核验。
- 07:46 VerifiedDot.Clip、Gram.Sizes 已编译。原始矩阵减去积分矩阵后，各项的绝对值 ≤2^600。整行建立带偏置的截断操作，保留到 degree r 的项，剔除多余高阶项时不丢失符号或改变低位。
- 07:50 Gram.Change 已编译，给出对 304 层所有增量表的核验规则。未改的层需要两张目录的索引相同、各增量均为零。scripts/arc/sets.py 负责生成组合证明。D01、D03、D06 已编译。
- 07:53 Triangle.Factor、Row 构建。scripts/arc/solve.c、cholesky.py、triangle.py 提出 129 个有理下三角因子，C 的 long double 运算只参与猜测，用不到任何浮点数正确性声明。分母为 10^24，6 列交织存储，核内证明与每项整数乘积相等。对阶 1 的候选左端用 11 行检查输入格式和时间，未把抽查结果用于任何结论。
- 07:57 Triangle.Real、Check、Cover 已编译。整数残差阈值 2^400 配合采样近似给出每项误差 ≤3·10^-13，全行 ≤10^-9。完整验证证书时，利用对称性、奇偶子空间嵌套、按 1/m² 的插值给出所有低阶的下界。具体 129 个因子的全行验证尚未闭合，仍无法推出无条件 Arc.Matrices。P000、P001、P040、P041 整批已通过。
- 08:00 Docs/AuditTriangle.lean 的 23 项查询仅依赖标准公理。scripts/arc/confirm.py 给出 129 组三角因子的逐行核验目标，采用完全相同的 Moments.tables、Gram.bank 和修正版符号。分批构建中。
- 08:08 Dual.Shift、Target、Test 通过。针对正文第 28 页，采用 B x G 的归一化导数，常数项在检验前合并两列之差，单环只取第一列。整数前代仅提供候选，内核用三角因子、Enclosure.jet 确认残差小于等于 2^277，给出每分量实误差 ≤10⁻²⁰，另按分母 10²⁴ 独立检验平方和。
- 08:10 Dual.Norm、Taylor 通过。Cauchy–Schwarz 用 K 的二次型和 10⁻⁷ 对角项分别控制解和残差，第九阶 Taylor 加上 Bessel 展开误差 ≤10⁻¹⁵√size。D0、D1 通过。所有 129 个 K 表已编译，表本身仅提供候选和长度界。
- 08:14 Dual.Price、Estimate、Inputs.D0–D5、Chosen 已编译。六组共 120 个整数候选列的乘积、平方和、半径、常数项与 Taylor 预估费用均由内核验证，包括 d=0 单环情形和交换次序。
- 08:17 数学复查发现 main.tex 第 711 行未解释南北合并所需的 √2。若常数 c 同时控制北端实部和南端虚部，各自用独立留量 r₁,r₂，则 c(√r₁+√r₂) 一般仅能推出 √2 c √(r₁+r₂)。取两留量相等非零即可看出这两条单端不等式不足以直接得到原断言。这里不主张 (5) 本身为假。替代方案不要求原文的第二个常数，保留总梯度下界 0.0017 D + R，以 R 支付六项费用，以 D 支付三次以上误差在内的全运动 Taylor 余项及其他初始误差，最后一起估计。Dual.Margin 已编译，two_poles 给出 0.049，combined_radius 允许其他初始误差 ≤0.0012√D，给出 0.084<0.085。Dual.Physical 已证明真实环上 β/B 乘子及频谱能量估计。尚须拼合真实留量、其余误差和全部联合修正。
- 08:21 Dual.Meridian、Orders、Six 通过。每端真实采样乘子和两实分量经总留量合并。with_errors 的条件明确为 Matrices、真实六组因子 Qualified、其他经度误差和真实运动余项。尚不能据此推出主定理。下一步对第 29–30 页用 GenericLaneRate 的真实复经度衰减替换四个中间层的专门 ODE 比较。
- 08:23 Docs/AuditDual.lean 中 35 项查询均只依赖三条标准公理。Aliases.Rates 通过，利用 exp(x/256) ≤ 1/(1−x/256) 在核内证明三个分区的衰减率。
- 08:28 Aliases.Bound、Budget、Caps、Interior、Total 编译。每一环的未保留项以测量过的复球谐量计，平方和 ≤ 5 q r^(2k)，前六层 k=2q，其余 k=q。核验真实点数及前 21 层站点，第 21 层起用正弦弦界、取整误差 11/2、两环相差最多一个点。全部层按每层最多 4 环相加，all_other 的范数界为 0.0012。此界足以替换第 29–30 页的 ODE 计算。132、147、149 单次已分别编译。
- 08:33 Aliases.Split、Pairing、Ends、Initial 构建。真实初始和取 observeRows，使用正阶复共轭、实基 √2 和南北相位，严格给出保留项为 Dual.primary，seed_error 将全余项界施于真实数据。combined 仍需要 Arc.Matrices、Dual.Six 以及真实运动的 Taylor 界。
- 08:36 Docs/AuditAliases.lean 的 23 个查询仅依赖 propext、Classical.choice、Quot.sound。Motion.Space 已构建，逐环平均投影、功率和范数恒等式适用于空环。
- 08:40 Motion.Exponential、Linear、Adjoint 通过构建。统一使用全局 θ 增加方向，点的指数运动已证明保持互异。latitude 给出真实运动的余纬，taylor 给出任意 L>0 的运动余项，samples_eq 将导数转置的范数平方严格识别为 Counts.samples。lower 仍依赖 Arc.Matrices。
- 08:42 Motion.Continuity、Correction、Joint 编译通过。self 以实际转置和实际点运动将 0.085 闭球映入 0.084 闭球。Motion.product 在任意纬向紧凸参数盒上同时求不动点，设计结论经重编号、全部整数余弦、所有非纬向实基导出。仍有 Arc.Matrices、Dual.Six 和纬向自映射等条件，不能用作无条件结论。
- 08:45 Motion 的 31 项 #print axioms 均只依赖标准公理。48 组权重全部编译通过。117 次存在性单次已过。
- 08:51 Motion.Drift、Sites、Powers 构建成功。经向漂移由高度比较和正弦下界得到，系数 0.13、0.06、0.04、0.025 已逐层证明。variation_bound 使用同一组功率，variation_tail 支付所有 b≥2。首组 Triangle.Checks.G00 经全矩阵核内核验成功。
- 08:58 Gram.Sets.S00–28 构建通过，后续正定性未完。Bridge.Base、Identity、Expansion、Equation 通过。high 给出真实非线性源的全部 b≥16 界。coefficient、low_zero、source_zero 处理单环、奇环和运动的逐项分解，expansion、equation 用 HasSum 对任意整数 k 重建真实余弦和，zonal 按已证 angular_target 回到球面概率面积测度。Frequency 编译，奇数周期全带代表已证。
- 09:09 周期分解 Cycle、Period、Kernels、Rounding、Extension、Nonlinear、Continuity、Exterior 均经 Lake。full_correction 给实际取整修正，full_nonlinear 给运动后所有非线性修正。truncate 从 b=16 起的总误差严格小于 4·10⁻⁷。continuous_nonlinear 证明联合连续。full_transfer 与 projected 处理真实外部折返符号和余弦作用，projected 仍要求解出外部方程。Gram.Patches.P011–039 均已编译，余下矩阵核验仍在进行。
- 09:19 Docs/AuditBridge.lean 的 56 个公理查询均在标准三项以内。Bridge.Preliminary、Regular、Mirror、Defect 以快照 PolarSinc 的解析延拓处理任意网格，链式推导的正确性不需要预设样本值。correct_unrounded 证明两端积分误差在全部带内频率精确抵消。偶数处才代入原文分式，k=0 的乘积用解析延拓，奇数处包括 ±1 不使用该分式。Pulse、Null、Box 构建。紧支撑脉冲以正确分量标志作用为零，两个振幅独立；局部物理盒已证明非空、紧且凸。后续仍须验证数值逆、盒内包含和全部未决次数。
- 09:20 Bridge.System、Output 经 Lake 构建。balance 把两个端点条件及外部方程合成一个有限维实线性自映射，Regular 表示其齐次核为零，balanced 给出精确求解，fixed_zonal 由不动点必得实际全部余弦矩。update_cont 和 design 构成联合 Brouwer 证明的最后一步。剩余的实质条件为 Arc.Matrices、Dual.Six、Bridge.Regular 和 Bridge.Invariant，均未标为已证。后两项须对一般网格使用真实核和盒数据验证。已接入根。
- 09:32 Docs/AuditProjection.lean 的 40 个公理查询通过，只见三条标准公理。Triangle.Checks.G00–09 的全行检查已编译。Deficit.Series、Tail、Initial 编译通过。对 |z±t|≤3/5，用无除小数的对称幂差递推计算实逆 sinc 和差商的前 32 项，分别给出 10⁻¹¹ 尾界。对全部 L≥1000 和 0<H≤149/100，X*/(4H) 以 1/16+H²/12 近似的误差 ≤10⁻⁷。尚未在离散乘子证书上实例化。
- 09:43 Deficit.Evaluation、Scan、Cells、Enclosed、Lookup 均通过 Lake。smooth 给出从真实复解析函数到实区间算法的等式，含 0 的延拓值，enclosed_ok 按原盒的频率区间给出分母、极差、sinc 和 X* 的外向舍入证明。scripts/bridge/cells.py 生成 538 个逆 sinc 差商候选，表仍在编译。Stencil.Types、Taylor 已编译。用正弦余弦和角公式把 K₀、K₁至 K₁₅、C 和端点脉冲分成标量与线性的三角表达式。在中心 1.058666 处三阶展开，各单个三角函数余差 ≤10⁻¹³。
- 09:49 Deficit.Bank 共 34 批、538 行均已由内核验证。查表使用 |j| 及 R、P 的偶性。Stencil.Linear、Fit、Cells、Grid 均已构建。fit 将三阶展开后的约化乘子误差限制为 6·10⁻¹¹，factor_bound 给出外部因子 ≤12。Docs/AuditDeficit.lean 共 33 项，只有 propext、Classical.choice 和 Quot.sound。
- 10:08 Stencil.Input、Data、Streams，Deficit.Zone、Grid、Input、Streams、Samples 构建。3×2×512 个极区复乘子样本均已在内核验证，每分量误差 ≤10⁻⁴。Transform.Rotation、Precision、All 对 -128..128 的 257 组 512 点反向单位根表核验圆周初值、两分量全行残差和 511 步累积误差。单幂误差不超过 2·10⁻¹⁴，Middle 给出带符号整数点积对变换实部的 3·10⁻¹¹ 误差。Transform.Alias 仅要求 |k|≥125 时的衰减，以 380 为间隔严格支付混叠。Constants、Floor、Polynomial、Polar、Done 全过。scripts/bridge/{inputs,polar,roots,dft}.py 只猜测整数字面量。158×257 共 40606 个点积实部向下取整已核验；其中 152 个输入向量的上游表 Stencil.Samples 仍有分批检查未结束。Multipliers.Source 给出三类核和脉冲在上游检查完成后的误差 13·10⁻¹⁰，polar_acc 得到极区输入误差 41·10⁻⁵。仍须验证参数代入与盒内包含。
- 10:14 Through120 构建通过并接入默认根。Docs/AuditOrbits.lean 中 paperDesign_through_120 仅依赖 propext、Classical.choice、Quot.sound，原文所有整数次数 1–120 有连续无条件结论。Stencil.Samples 全 512 点、Multipliers.Real 和 Proof 构建通过。正进行 25 个参数区间的行证书。尚未闭合的范围为 121–998 中未证各次和 999 以上统一段。
- 10:19 Multipliers.Ledger 已编译并加入根。certified 对每个 i<25 和所在网格的所有参数给出 20×2×257 个真实 Fourier 系数的包含界。核验 25 万余个中心和半径，含符号及偏置范围。正在利用卷积与外部线性系统的伴随形式对所有输出独立做区间包含检验。
- 10:29 Triangle.Checks.G11、G13、G17、G20、G24、G26 的整数因子逐行核验通过。Dual.Verified 接入这六个组，verified : Six 经 Lake 编译。Docs/AuditTransform.lean 28 项审计都在标准公理以内。VerifiedDot.Block、Convolution、Reverse 和 Projector.Rows、Kernels、Column、Test、List 构建成功。正在核验候选纬向投影行，余量以最终内核结论为准。
- 10:38 59 批 Gram.Patches 全部完成，Triangle 各组正定性仍在编译。Projector.Result 构建。用 q 为任意整数行的线性恒等式把脉冲、外部未知量和原始 18 个源的作用一起计算。conclusion 从通过的数值行和真实输入模型得到带误差的物理输出。中部和两端输入包络仍未闭合。Docs/AuditProjector.lean 查询 21 项，包括 Dual.verified 和 Model.predict，公理限于三条标准公理。
- 10:56 Forcing.Site、Polynomial、Profile、Power、Sources、Prefix、Pitch、Table、Reflection、Noise、Body、Budget、Inner 均由 Lake 编译通过。非线性源包含按 k=1..15，累计取整包含保留两个公共参数，并使用两个 sinc 因子的 5 次余项。反射偏移依次为 1、0、−1，逐个系数容许加 3 个末位。body_in 把周期卷积截断误差不超过 3·10⁻⁵ 的前提转成每行伴随估计所需的直接项。25 组前缀首次全部通过，实例重命名后待重建。其余表分批核验中。中部 X、Y 包含将用离两端至少 64 层的独立外部变量估计；直接代入极区外部粗界不足以支付某些 Y 行。目前未宣称统一段已证。
- 11:13 Window.Cut、Address、Linear、Poles、Tips、Interior、Bounds、Inputs、Context、Gauge、Global、Local、Apply、Regular、Invariant、Cover 以及 Cells.V00–03 已编译，最后一批 lake build 为 7806 项。重建 25 组前缀通过。已将任意极点方向的局部坐标置入真实周期，与所有列的反射和非线性截断合并。证明外部变量在 64 层后收紧，并证明齐次方程零核和物理盒的包含，二者以逐参数表的核验为条件。Window.of_checks 只剩 Coverage、Arc.Matrices 两组有限检查。Projector.Checks、Forcing.Checks、Forcing.Reversals 和 Triangle.Checks 正继续构建，不能把单个参数覆盖外推到所有参数。1–120、121–123、125、127、129、131、132、135、139、143、147、149 的单次根已有编译，121 起其余次数需另验。
- 11:27 Docs/AuditWindow.lean 共 28 条查询通过，依赖在 propext、Classical.choice、Quot.sound 以内。Forcing.Reversals 25 行全部构建成功。Triangle 组 G00–30 和 G40–43 完成。其余组尚在继续。新的有限度数探索以对称纬圈、经度投影及整行整数验算为目标。scripts/finite/study.py 与 triple.py 是候选搜索实验。原始种子的中央双环若简单改为近等数且舍弃该处大频率的正贡献，则 t=302、m=151 的尝试给出负值。这是该替代法的障碍，不能推断原证明有误。正测试三个同数多边形匹配奇偶点数的替代方案。
- 12:07 新路线 Dense 采用南北与经度反射对称、赤道单环和半步错相双环。L=t+1，有限范围选 L=127–999。每个阶 m 的径向函数按偶阶余弦或奇阶正弦展开。以连续阶段的角向估计为基础，按同奇偶的连续阶组检验实二次型。Dense.Basic、Word、Factor、Core、Schema 的初步编译已通过。DenseReaders 只产生候选整数字面量和数据构造子。因子核对、表的连接及整行误差全部用 decide +kernel。试运行的证书不能代表真实样本验证。
- 12:13 在新路线发现当 q 为 50 的倍数时，若对 100m=78q 仍给正的平均权重，则与 100m=22q 的最近项不能同时使用现有下界。例 q=50，m=11 和 39。将中间区结束条件改为严格小于，重编规则，重新提出所有相关候选。早先 6 个网格未能给出所需分解，改选网格后均有新候选。整数高位分块的低 64 位另外用于区分首分量为零的列，读出时舍弃并在 tagged_eq 中证明不影响任一项。
- 12:16 原文 1–125 的无条件结论 Orbits.Through125 通过 Lake，编入根，Docs/AuditOrbits.lean 复查 paperDesign_through_125 仅三项标准公理。原有 126–150 的逐次轨道检查中尚未完成的几批成本很高，暂停其中三批，以统一的 Dense 证书路线处理 126–998。之前的独立源和已闭合结论全部保留。
- 12:19 统一段 Triangle.Checks.G00–47 全部完成，Triangle.All 合并 8525 个 Lake 任务通过。Docs/AuditMatrices.lean 复查 all_orders 和 matrices 只有 propext、Classical.choice、Quot.sound。即 Arc.Matrices 现已无条件成立。Forcing.Checks 25 组全部构建，Projector.Checks 仍在进行中。UniformConclusion 须待其全部成功才可构建，尚未宣布统一段完成。
- 12:20 Dense.Bits、Read、Integrals、Shape、Outer 经本树 Lean 开发编译，验证 1536 对系数和相邻差的整数不等式、整行截位、权重外积与常数项。L=127、152、250、310、601 两个奇偶组的行检查已构建。仍需给出系数的积分含义、完整矩阵判定的正确性、输入与真实采样的连接、谱界到实际设计及全部次数的逐项核验。
- 12:35 Dense.Sums、Ledger、Bounds、Matrix、Cover、Quadratic 通过 Lake。Witness.certified 从所有行的检查中抽取任意指定阶的同一组因子，lower 把分量误差 2^155/2^164、对角余量 16、列数 ≤512 合成 1/40 倍一范数平方的下界。L=999 两套 Q 证书已全行通过；.work/bulk/Tall.lean 另验了 Q9991 的 Shape 与任意匹配阶 Certified 的公理。此处尚未给出实际球面点存在性。其余 Q 正在分批核验。正在补经纬位置、精细相位列及多项式列与真实矩阵的连接。
- 12:46 Dense.Probe、Cuts 通过 Lake。Dense.Foot、Waves、Height、Rotation、Strips 通过 Lean 编译。精细位置按 x/2^110 定义真实余弦，在单位圆上检查正弦与倒数，Waves 由逐项整数界得到两分量递推。Rotation 中真实旋转范数是 1，因此所有不超过 512 项的余弦、正弦误差统一 ≤2·10⁻²⁷。Strips 还原四个采样列及首倍频列的整数误差。L=129、130、133 最初没有通过 2⁻⁵⁶ 的纬向矩检查，改成 2⁻³³ 后这三项均通过，严格实数费用须据此上界证明。L=127..300 的 Q 全行已构建；额外 Charts 检查在进行，凡通过者均有 Completed L，含同一组 x 的两种奇偶、离散多项式差分、赤道、几何间距、总数、每项校正费与半径、初始矩的整数检查，仍须连接到存在性。
- 12:57 Dense.Values、Columns、Scalar、Sampling、Discrete 与修订的 Cover 均通过 Lake。singletonFirst 保证偶类中含 0 的带恰为 {0}，避免对 m=0 误用水平能量。实样本误差分别 ≤5·10⁻²⁴、2·10⁻²⁴、10⁻²⁴，每组全部带权平方误差 ≤(1/20000)size²，全部组合后保留 (1/100)size²。仍有低次多项式列的正罚项须消去，连续积分亦待识别。Dense.Difference 已通过 Lean，证明全频格上的自伴分部求和和下降阶乘三角递推。L=127–999 的 1746 个 Q 文件全部已生成，生成种子副本在 scripts/finite/seeds 中。尚在分批检查。
- 13:18 Dense.Difference 到 Native 的完整依赖经 Lake 编译通过（4059 项）。用下降阶乘识别离散多项式的谱，反射处理频率零，检验低阶罚项落在消失条件的正交补内并支付取整误差。连续项由三角积分和极点消失矩还原。Native.bound 证明各通过整行检查的带对真实经向通道的下界，含零阶去常数后和正阶两种。L=127–300 的 Q 和 Charts 全部经 Lake，U200 和 U300 区间合并均已编译。这些检查尚须结合经度估计、初值与指数运动才是球面设计的存在性证明。正在分批检查其余 Q、Charts 和统一段的投影行。
- 13:35 Docs/AuditDense.lean 的 33 个查询已通过，含两个区间和 Native.bound。Dense.Tariff、Classes、Bins、Harmonics、Angles、Compare、MainTerm、Rings 经 Lake（4067 项）。针对有限段重新证明经度下界，保留未去平均的零频，半周期相位即使在双主频、缺主频、折叠同余的情况也同时处理，赤道环单独使用 q≥2L。Ready.radial 从一套输入的全部检查得每阶下界。Modes、Readout、Field、Seed、Distance、SpotEnergy、Frame 已经 Lean 验证。Ready.frame 将各阶加总后给出 margin*‖y‖²+100*L²*reserve ≤100*totalPower。投影只保留南北和经度反射不变的实模式，包含非常数纬向模式，还需在实际不动点证明镜像运动、初始残差和包含。中间有限段存在性尚未闭合。
- 13:46 Dense.Exact 经 Lake 编译成功，含 4111 个任务。完成转置和校正的闭球估计、同一不动点、南北及经度反射置换、正弦与奇径向模式自动消失和所有模式到实多项式的还原。Ready.design_of_initial 仍有 InitialBound 条件。Docs/AuditCorrection.lean 中这一路的 30 项查询仅依赖三条标准公理。
- 13:50 Dense.OffAxis、PolygonSum、Swing 经 Lake 编译成功，含 6166 个任务。真实测量向量投影的范数单调，q<110 的首倍频两相位互为相反数，空环为零，赤道所有正阶为零。其余项每个多边形 ≤16·10⁻⁸，合并 ≤2·10⁻⁴ 倍测试向量范数。纬向部分的整数检查尚须解码并与真实面积归一化对应。
- 13:55 Dense.AxialCode、AxialCosine、AxialMean、AxialSize 和 Conclusion 全部经 Lake 编译，含 6183 项。解码整行，逐频率真实未平均余弦矩与 2L² Cint(i) 相差 ≤2·10⁻¹⁰，Cint(i) 是 sin θ·cos(2iθ)/4 在 0 至 π 的积分。正次数零阶模式用 radInn_degree_ne 证均值为零。加法公式和圆周无混叠给出系数绝对值和 ≤51200‖y‖，支付纬向 ≤10⁻⁴‖y‖。Ready.initialBound、Ready.design、Completed.design、Span.paper 已无未决解析假设。U375 已过，1–374 连续结论的合并入口在编译。L=376–999 仍在进行实例核验。
- 13:57 Projector.Checks.V00–24 的全行核验通过 (6911 个任务)。UniformConclusion 开始构建，仍待合并核验及审计。
- 13:58 Dense.Through374 全部 11412 个任务成功；Docs/AuditFinite.lean 复核的 14 项均限于 propext、Classical.choice、Quot.sound。paperDesign_through_374 已对 1–374 全部整数成立。还需对 375–998 的各次完成两套矩阵和一套几何证书。所有实际检查以各自的 Lean 定理为准。
- 14:00 Printed 建立 points_as_integer、points_as_real、ExactTo.printed，直接对原文整数 t 写分母 ((t:ℝ)+1)^2、总次数 (p.totalDegree:ℤ)≤t 以及 1/(4π) 面积积分。已通过 Lake。
- 14:01 Window.Cells.V00–24、Window.All 和 UniformConclusion 共 11436 项构建成功。squareDesign_from_999 与 paperDesign_from_999 已无条件证明 t≥999 的无限段。原文 999 在两段重叠，主结论将仅用统一段负责该次。已接入默认根，同时接入 Dense.Through374 和 Printed。剩余有限次数核验仍未结束。
- 14:05 Docs/AuditUniform.lean 15 个查询通过，含 CapLedger、NativeCapSum、Window.complete、Context.regular、Context.invariant、Triangle.matrices、Bridge.design 和 paperDesign_from_999。Docs/CheckSigns.lean 中五项查询通过，验证误差项正负号的标量反例和两端合并的区别。均只依赖三条标准公理。
- 14:06 在 C641 试验显式 noncomputable def 后，L≥426 的 Chart 数据声明统一加此标记，生成器同步。只取消编译大整数列到未使用的 C 函数，所有字面量、定义体及 decide +kernel 证明逐字保留。C601、602 重建分别用时 69、70 秒，调整前 277、279 秒。高段 C 批次在调整后重新启动，Q 的内核检查继续。
- 14:09 当前默认根 lake build 成功，20314 个任务。该次根仅接入 1–374 和 ≥999 两段。新增 MainTheorem.lean 与 Docs/AuditMain.lean 为最终合并及查询入口，需等 Dense.allFinite 的全量核验通过之后方可构建、审计和纳入默认根，当前不据此宣布全称结论。
- 14:12 [CheckBoundaries](CheckBoundaries.lean) 通过 Lean。独立复核 t=1、9、10、100、101、125、126、256、257、300、301、998、999、1000。最大有限输入 C999 由两组 Q 和完整 Chart 核验，给出无条件 998 次设计。upper_join 对所有整数 t≥998 接入原式。两项公理依赖限于三条标准公理。
- 14:14 [Restrictions](../SphericalDesigns/Restrictions.lean) 通过 Lake 共 3172 项。对原文函数空间的每个元素证明连续性、在通常面积及归一化面积下的可积性。证明 HasSquareDesign 与整数基数的有限集形式、函数限制空间和归一化面积积分的组合等价。
- 14:15 Docs/AuditRestrictions.lean 的十个查询都只见三条标准公理，含面积的正交不变性及可积性。
- 14:17 L=301–475 中此前未编译的所有 Q 模块批次完成，共 357 项 Lake 任务。合并先前单独核验的输入，L=127–475 现已逐个完成奇偶两组的矩阵检查。C376–425 和 C426–475 的几何、纬向余项及同一配置核对分批继续。
- 14:23 [AreaParametrization](../SphericalDesigns/AreaParametrization.lean) 通过 Lake 共 3192 项。新证 integral_area_latlon，对原文整个多项式限制空间，将标准体积的 toSphere 积分还原为通常的球坐标二重积分，权重为 sin θ。用频率积分、余弦代换与笛卡尔坐标展开，独立于设计证书。
- 14:27 [SurfaceCoordinates](../SphericalDesigns/SurfaceCoordinates.lean) 通过 Lake 共 3207 项。解析核对已由多项式推广至全体连续实值函数。用坐标分离点和 Stone–Weierstrass，证明 surface_measure_formula 与 normalized_measure_formula。14:28 `lake env lean -s 196608 Docs/AuditRestrictions.lean` 的 16 项公理审计全通过。
- 14:30 逐一比对本地导入图和已产生的 Lake 记录，主定理依赖的程序清单与预计相符，待构建的部分仅剩 Dense 的 Q、C、分区根、allFinite 和 MainTheorem。构建任务本身按每份源文件的实际 Lean 检查来验收。
- 14:32 逐文件检索 SphericalDesigns、FixedPointTheorems、SpinShell、DenseReaders 及 Docs 中全部 Lean 源。三个关键字命中处均为注释，六处 elab 已查看，未见占位、外部公理或原生判定。Docs/InspectCertificate.lean 独立复核 L=999 的两组末行、完整配置和 t=998 的 998001 点有限集，九项公理查询通过。C999.geometry 无公理，C999.done 仅 propext、Quot.sound，last_count 增加 Classical.choice。
- 14:32 L=426–475 的全部 C 和 U475 通过 Lake 共 162 项。U655 与 C536–550 进入编译。继续核验中间区间，未把相邻未核完的分段视为已接通。
- 14:35 U425 通过 Lake 共 162 项。14:39 合并 U200、U300、U375、U425、U475，得到 first475 : Span 127 476 和所有整数 1≤t≤474 的无条件 through474。Lean 检查与公理查询通过，前者仅 propext、Quot.sound，后者增加 Classical.choice。该次使用的源文件保存在 [CheckFirstBands.lean](CheckFirstBands.lean)。
- 14:45 L=602–655 的 U655 和 536–550 的独立 C 检查完成，合计 219 项。审计最后一行的实例如 Docs/InspectCertificate.lean。全体输入的内核计算继续，下一步是连接 476–550。
- 14:48 L=601–643 与 476–535 的批次通过，共 319 项。14:49 U550 已通过，连接 476–550。14:52 含上端 C999、C973–975、C941–944 等的批次共 148 项通过。最新分区根为 U200、U300、U375、U425、U475、U550、U655；其余仍在内核核验。
- 15:19 chJoin550 全部 360 项通过。有限段统计为 1241/1746 个奇偶组模块、566/873 个配置模块。其余 52 个已有完整奇偶组、尚未核验配置的实例已送交 Lake，继续分批核验。
- 15:53 ch573 批次 166 项通过。当前 618 个配置和 1351 个奇偶组已编译，下一批新增 55 个已具有两组矩阵的配置，含 L=574–589 与 675–688。Q 编译批次仍在运行。
- 16:10 再核本地 Lean 4.24.0 提交 797c613eb9b6d4ec95db23e3e00af9ac6657f24b 及九个库的提交，均符合锁定版本。Docs/AuditMain.lean 增加一条目标类型只含 Mathlib 对象的原文核对，显式使用欧氏三维单位球面、有限集整数基数、总次数限制及 `volume.toSphere`。已用 1–9 的 `paperDesign_one_to_nine` 验证这条转换，仍需用全称定理编译整份审计。
- 16:11 有限段 1407/1746 个奇偶组和 654/873 个配置已完成编译。L=476–600 的最后四项矩阵验证在运行。
- 16:14 d600 全部 259 个 Lake 任务完成，含 L=476–600 的 250 个奇偶组，已开始合并 U601。
- 16:16 Docs/AuditMain.lean 另检偶组与奇组的维数之和为 L，每个经度阶 m<L 的同一分解覆盖该组全部行列。先以 C127 测试这一步转换。对 127≤L≤999 的 873 个配置，两组维数之和总计 491499，Lean 算术检查通过。全区间的行覆盖证明要以 Dense.allFinite 的编译为准。
- 16:19 U601 全部 165 项构建通过。16:25 `.work/Verify654.lean` 使用前八个分区根及低次数证明，得出 `through654`，对每个 1≤t≤654 的整数给出原文有限集。原文直接展开式和 127≤L≤655 的同一配置全阶行覆盖均通过，`#print axioms through654` 仅 propext、Classical.choice、Quot.sound。该文件用于中间验收，最终全量复核入口是 Docs/AuditMain.lean。
- 16:31 ch589 共 175 个任务完成。为已有两组矩阵的 43 个配置启动下一批，含 L=689–703、762–770 及各高段的待验配置。16:32 U755 编译通过。仍需 U710 及更高段。
- 16:48 d710 共 227 个任务结束，L=127–775 的全部矩阵已核验。开始编译 U710 和 13 个已经具备两组矩阵的后续配置。原文附录 A、B、C 与替代分段的行号和次数计数补入 Docs/Manuscript.md。
- 16:59 ch703 共 276 项成功。17:00 ch710 共 216 项成功，含 U710、C954。U200 到 U755 的前十个分区根已全部编译，覆盖 L=127–755。总进度为 1528/1746 个奇偶组和 747/873 个配置。C954 在本证明中核验全部模式，独立于旧树中仅含纬向等式的 954 特例。
- 17:02 [Audit954.lean](Audit954.lean) 的 9 项公理查询通过。复核原有 exists_distinct_zonal 及条件式 High.from_low，另由 Dense.C954.done 直接证明 all_polynomials_953。910116 个互异点对 953 次及以下全部三元实多项式等权精确。新结论不要求旧分支的低阶条件，公理限于 propext、Classical.choice、Quot.sound。
- 17:11 ch780 共 55 项通过。17:24 ch782 共 37 项通过，当前已编译 1583/1746 个奇偶组及 771/873 个配置，后续 17 个配置已有两组矩阵。剩余的矩阵模块在运行。
- 17:36 ch787 共 61 项通过。17:47 ch790 共 135 项通过，含 U910。已编译 1629/1746 个奇偶组和 800/873 个配置。默认根尚未接入全称定理。最终审计额外包含三个次数分段和 Dense.allFinite 的公理，一共 19 次查询。
- 17:48 d972Tail 共 21 项成功，17:54 d861 共 13 项成功，17:57 ch793 共 40 项成功。开始 U845。复查默认库和 Docs 的完整 Lean 源文件，扩展扫描内核检查开关、环境修改、外部调用、原生判定、占位和声明生成等关键词。逐一核对 21 个命中位置，含 6 个 elaborator、4 处注释、5 处以 external_atom 或 external_sample 重写及 6 处数据字符串。五个数据 elaborator 只输出字面量和数据，另一个为快照 ExactOpaque 中的完整项传递。最终以完整构建和递归公理审计为准。
- 18:06 d966 和 ch795 全部成功。U845、U910 分区已过，共有 820 个配置和 1665 个奇偶组的编译结果。L=973–999 的末段仅余一组矩阵及两个配置尚在处理。
- 18:14 ch798 共 40 项通过。18:18 ch800、d926、d999 三批共 104 项成功，L=973–998 全部 52 组矩阵的检查通过。18:21 ch802 共 108 项成功，含 U999。L=973–999 已无缺口，接续到 L≥1000 的统一段。
- 18:24 ch849 和 d804 共 219 项成功。18:26 U804 全部 159 项构建通过。前十二个区间根已完成，连续覆盖 127≤L≤845。全部 873 个实例中仅余 25 个配置待验，待合并的分区根为 U880、U940、U972。Docs/Manuscript.md 增补矩阵余项的独立先验界、256 位分组和实二次型下界的核验说明。
- 18:30 ch850、d940Tail 完成。18:34 临时检查文件 `.work/VerifyRanges.lean` 实际合并 12 个中段区间和低次证明，并另合并 U999 与统一段。整数结论 `upto844` 和 `from972` 分别覆盖 1–844、972 及以上。两项递归公理查询均仅见 propext、Classical.choice、Quot.sound。中间仍有 22 个配置和 33 个奇偶组待验。
- 18:35、18:37 和 18:40 的三个补充批次各 19 项，C851、940、962、852、859、918、880、919、923 全过。18:41 d972 全部 73 项成功，L=941–972 的 64 组矩阵均通过。已启动 U972 合并。
- 18:42 d931 全 19 项通过。18:43 U972 共 108 项通过，包括 C963。18:44 C853 和 C931 通过，尚未完成的配置仅为 L=854–858、868–869、920–922，属 U880、U940 两段。
- 18:45 C868 和 18:47 C920 通过。18:53 C854、C855 通过；当前余下的配置为 L=856、857、858、869、921、922。
- 18:54 C921、18:55 d940 全部 129 项、18:56 U940 共 102 项均已通过。19:00 d869 共 25 项成功。剩余的矩阵均在 L=857、858 两个配置中。还需完成 U880、全区间和默认构建。
- 19:01 C856、C869 编译成功。19:07 d880 全部 161 项完成。127≤L≤999 现已全部核验两个奇偶组，共 1746 个矩阵模块，待 C857、C858 和 U880 最后合并。
- 19:08 C857、C858 及 U880 共 117 项构建成功。L=127–999 的 873/873 个配置，1746/1746 个奇偶组，17/17 个分区根已通过 Lake。将 MainTheorem 引入默认入口，开始实际运行 `lake build`，其中包括全体分区的 allFinite 和最终三段拼接。
- 19:22 默认入口的 `lake build` 成功，22205 个 Lake 任务。Dense.allFinite 编译用时 6.9 秒，MainTheorem 用时 35 秒，默认根用时 19 秒，含依赖扫描的本次构建总时长 13 分 50.6 秒。这里使用本次接续期间已分批由 Lake 检查的上游模块。主定理 manuscriptClaim、paperDesign、equal_weight_spherical_designs 和 spherical_designs_normalized 均已通过。随即开始实际运行 `lake env lean -s 196608 Docs/AuditMain.lean`，等待 19 项查询。
- 19:23 本地依赖清点得到 MainTheorem 依赖的本项目模块 15355 个，默认入口递归导入的本项目模块和入口共 18918 个。逐个查看本地 Lake 构建标记、工具链版本与输出记录，未发现漏项。统计仅供维护。
- 19:25 [CheckStatement.lean](CheckStatement.lean) 通过 Lean。输出的存在量词明确显示编号域 `Fin ((t.toNat + 1)^2)`。另以仅含 Mathlib 对象的类型，从主定理推出三元实多项式在同一有限集的等权求积等于对 `ENNReal.ofReal (1/(4*Real.pi)) • volume.toSphere` 的积分。这个文件适合快速核对量词，完整公理检查继续运行。
- 19:30 `sha256sum --quiet --check Docs/LeanSources.sha256` 退出码 0。传输清单含 27529 个本项目 Lean 源文件和 3 个构建及版本文件，共 80389083727 字节。输入生成脚本、临时开发文件、编译产物和依赖缓存均未纳入。该清单也覆盖原树保留的非默认模块，不能据文件数推断验收范围。
- 对 [默认构建输出](Build.txt) 检查了 1844 条警告，包括未使用或不可达的 tactic、冗余 simp 规则、记号用法、弃用名称和 18 条大幂运算在简化阶段保持原式的提示。大幂的自动展开存在阈值，未展开时相应表达式仍作为符号项参与证明。没有未完成证明警告，最终构建成功。
- 20:10:54 `lake env lean -s 196608 Docs/AuditMain.lean` 以退出码 0 结束。直接按 Mathlib 类型写出的原文命题、整个中段同一配置的两种奇偶组行数与所有经度阶覆盖、原文五段重新拼接均成功。20:11 逐一比对查询名称与 [原始输出](AuditMain.txt)，19 项全部吻合。Dense.allFinite 仅依赖 propext、Quot.sound。其他 18 项均仅依赖 propext、Classical.choice、Quot.sound，含 manuscriptClaim、paperDesign、equal_weight_spherical_designs 与 spherical_designs_normalized。全称目标已完成，未遗留条件。构建和查询输出仅用于核对实际运行，完整证明见本项目 Lean 源。

### 构建与主定理审计后的独立复核

- 20:13 核对 [工程说明](../README.md)、[原文对照](Manuscript.md) 和本记录中原有的 108 个链接，全部有效。默认入口与四条全称定理的源文件均未在构建后发生改变。
- 20:14 开始运行 `lake --rehash --no-build build`，要求 Lake 重新计算文件散列，检查现有构建结果。
- 20:16 [Replay.lean](Replay.lean) 通过 Lean 自身读取默认根的导入闭包，得到 18918 个本项目模块，1553023 个声明。20:17 开始逐模块重放。从每个模块的编译产物取出声明，使用 Lean 4.24 的 `Lean.Environment.replay` 在仅有该模块导入的环境中重新送交内核。程序拒绝项目公理，不加载项目扩展，不重跑项目的数值数据读取器。这项额外核验独立于上述构建和 19 项公理查询。
- 20:20 原始快照压缩包 SHA-256 与目录标识一致。对工程以外的 10944 个原文件执行散列核对，结果全部匹配。工程中原有的 7424 个路径均保留，改过的 8 个文件列在 [Snapshot.md](Snapshot.md)。新增的独立重放程序也列入源码传输清单。
- 20:23:47 更新后的 `sha256sum --check --quiet Docs/LeanSources.sha256` 全量通过。27530 个 Lean 文件与 3 个构建及版本文件共 80389086411 字节。只读核对的 `git apply --no-index --reverse --check Docs/Inherited.diff` 也成功。
- 20:32 `lake --rehash --no-build build` 用时 17 分 59 秒，退出码 0。[完整输出](Rehash.txt) 的结论为 `All targets up-to-date (22205 jobs).`。此项核对构建状态，逐模块的证明项重放另计。
- 20:33 独立重放试验检查了有限段上端的 `Q9990` 共 1008 个声明，其中 1005 条定理。正式批次另计。20:46 初始一组 240 个模块全部重放通过。已把导入闭包按工作量分成九组，核对无重复、无遗漏。
- 20:56 重放 `Projector.Checks.V00.B000` 至 `B256` 的九个模块时，进程默认 8 MiB 主线程栈引发 `(kernel) deep recursion detected`。这九项未计入重放通过数。把进程主线程栈上限改为 256 MiB 后，20:59 单项试验 `B000` 的 97 个声明全部通过。开始按同一设置补验整组。原始构建、证明项和内核检查选项均未改变。
- 21:12 九个投影模块全部重放成功，退出码 0，核对了 873 个声明，含 585 个定理。未改变任何证明。复现时应同时给 `lean --run` 的主线程和 Lean 工作线程设置足够的栈，见 [重放说明](Replay.md)。
- 22:07 重放已覆盖 `CapLedger` 的 11 个声明和 `NativeCapSum` 的 14 个声明，其中分别有 10 条和 14 条定理。还核对了 `MeridianFrame`、`AllSigned`、`HighFrame` 与本地 `FixedPointTheorems.brouwer`。当前累计 3121 个模块已有逐项核对结果。
- 23:07 逐名核对已有的 4810 个模块及 248651 个声明，均与实际导入清单吻合，未重复。其中 235055 条定理。按 Lean 重放接口另计 81 个编译实现，全部完成后再统一核对名字。两组有限证书的重放包含 `L=954` 在内的高段。
- 23:40 统一段的 `Arc.Source`、`Arc.CheckCells`、`Arc.Rescale` 已重放。前者核对了 25 格的原始数据、预置计数与区间包含。重放该模块时一度占用约 12 GiB 匿名内存及交换空间，暂时减小并发后正常完成。

## 2026-12-25 UTC

- 00:19 默认根的额外重放有 6515 个模块已逐名核对，390521 个声明中有 371326 条定理。原文的存在性主定理、默认构建及递归公理审计在前一日均已完成。此处继续独立核对编译后的项。
- 00:41 [ReplayAux.lean](ReplayAux.lean) 在全体本地模块中检查项目公理声明及重放接口会单列的实现。未发现项目公理。[101 个实现](ReplayAux.txt) 遍布 70 个模块，全为标记 `partial` 的 `_unsafe_rec`，同一模块中均有对应的非 `partial`、非 `unsafe` 普通定义。该程序仅用于补充审计。传输清单中加入了这一份审计源码。
- 00:44:37 完整源码清单更新后重新运行 `sha256sum --check --quiet Docs/LeanSources.sha256` 退出码 0。现有 27531 个 Lean 文件、3 个构建及版本文件，80389087823 字节。增加的是可独立运行的审计文件，未动库或证书。
- 01:23 已检查的 8006 个模块覆盖 503288 个声明，含 478085 条定理。加入有限段 873 个配置模块的重放，和两组矩阵模块分别计数。
- 02:32 已处理 9647 个模块，646101 个声明，含 616107 条定理。逐模块清点实现数，70 个模块的 101 个单列实现已全部与 [ReplayAux 的独立输出](ReplayAux.txt) 匹配。
- 03:41 额外重放的上层 21 个模块已逐一完成，包含 17 个有限区间根、`Dense.allFinite`、`MainTheorem` 和默认入口。这里各模块只加载自身的导入再检查自身的声明，故还要核对其余上游模块。所有分组均已提交。
- 04:25 逐一核对已有的 12768 项重放记录，与逐模块清单完全吻合，覆盖 881548 个声明，其中 845210 条定理。默认入口所导入的 18918 个本地模块均在交付源码清单中。
- 04:26 增加独立审计程序 [ProofDependencies.lean](ProofDependencies.lean)。先查明默认入口中的行区间定理共 447579 项。一个区间可以覆盖多行。开始用 Lean 自带的公理查询遍历检查整数主定理实际用到的声明，包括每个有限实例的证书和极区两项修复。之后还将以所有本地定理为起点查询公理并集。仅有声明名的预检查不计作成功。
- 04:34:53 纬向组原批次退出 123。错误输出只有先前 9 条主线程栈限制记录，其余 721 项成功。04:35 用两份成功输出逐名核对原组清单。差集恰是 `V00.B000`、`B032`、…、`B256` 九项，已于前日 21:12 补验成功。两批并集覆盖 730 项，未重复，含 43255 个声明，重放 43251 个，其中定理 28432 条，另计 4 项编译实现。没有把首次失败的记录计作成功。
- 04:44:23 `lake env lean -s 196608 --run Docs/ProofDependencies.lean` 退出码 0，用时约 18 分钟。[实际依赖输出](ProofDependencies.txt) 记录整数主定理直接和间接引用的本地模块 13471 个，声明 1480740 个，其中定理 1447013 条。包括低次的逐项构造、中段全部 447579 条具名行区间证明、统一段 25 格、`priced_cap_site`、`cap_population`、`signed_cap_sum`、`Arc.Row.compare` 和 `Dual.combined_radius` 等。对默认入口内全部 1510039 条本地定理的递归公理依赖求并集，仍恰为 propext、Classical.choice、Quot.sound。程序未发现缺失名字，主定理引用的本地声明均无 unsafe 或 partial 标记。它复用 Lean 的公理查询遍历，逐模块内核重放仍在继续。
- 04:47:07 新增的独立审计源码纳入 [LeanSources.sha256](LeanSources.sha256) 后，`sha256sum --check --quiet Docs/LeanSources.sha256` 全量成功。清单共 27535 行，覆盖 27532 个 Lean 源文件及 3 个构建与版本文件，合计 80389093571 字节。与 00:44 的清单相比只新增 `Docs/ProofDependencies.lean`。主证明与原审计文件均未改变。
- 05:02 已核对 14271 个重放模块。05:04 核对源码和编译产物时，发现 265 个模块在写出 `.olean` 后曾再次写入源码。它们的源文件早于默认构建及重新计算散列的核对。Lake 判断文件内容与构建相符。为进一步排除两者不一致，在独立输出目录 `.work/recompile` 直接重新编译这些源文件，逐项以 `cmp` 比较新旧产物。未覆盖默认构建产物。05:04:47 先试的 `Orbits.Finite.Degree015` 新旧输出逐字节一致，剩余 264 项于 05:05 启动。
- 05:38:18 补充复核中，基础模块这批 7024 项全部核验，名单完全匹配。重放 88384 个声明，含 74931 条定理，另计 79 项递归实现。包括 `AreaParametrization` 和 `SurfaceCoordinates` 的球坐标测度公式。本次分组用于控制计算资源，数学证明仍按库文件导入关系组织。
- 06:40:56 其余 264 个模块从当前源文件重新编译、比较的批次成功，退出码 0。06:41 用 `cmp` 再次逐一比对[全部 265 个模块](Recompile.txt)的新旧 `.olean`，逐字节相同。编译与比对命令见 [独立复核说明](Replay.md)。重新核对默认构建、重算散列、命题核对和公理查询的原始输出，及源码传输清单的范围，均未发现差异。
- 06:57:45 `Gram` 组 1664 项全部重放完成，名单无差异。226133 个声明中重放 226130 个，含 218671 条定理，另计 3 项递归实现。当前总计 17267 个本地模块完成额外核验。
- 07:38:19 三角分解组全部 2348 个模块重放成功，含 238224 条定理。07:41:40 有限段配置组全部 873 个模块重放成功，包括上端 `C999`，含 17460 条定理。两组输出分别与分组清单逐名匹配。当前只余轨道及输入矩阵两组的额外核验。
- 07:52:39 轨道组 4272 项重放成功，逐名对照无差异。已重放的其他组中也有轨道通用引理。剩余一项为最高有限次数的偶组 `Q9990`。
- 07:53 最后另建只用于输出的目录，复核关键源码。在 `LEAN_PATH` 中直接添加空的包首目录，会令 Lean 在其中找不到 `MeridianFrame.olean`，首次尝试止于导入。随后在独立输出目录将其他上游模块链接到已检查的构建结果，保留要重编的 8 个位置为空。07:54:33 先后重新编译 `WindTail.CapLedger`、`WindTail.NativeCapSum`、`Orbits.Through125`、`Dense.Conclusion`、`Dense.allFinite`、`UniformConclusion`、`MainTheorem` 和默认入口。8 个产物逐字节匹配。使用这些重新编译的模块执行 [CheckStatement](CheckStatement.lean)，输出与先前一致。此外两个极区文件内的[四个公理查询](AuditCaps.txt)都只列三项标准公理。
- 07:56:35 从当前环境重跑 [CheckSigns](CheckSigns.lean)、[CheckBoundaries](CheckBoundaries.lean)、[Audit954](Audit954.lean)、[InspectCertificate](InspectCertificate.lean) 与 [AuditUniform](AuditUniform.lean)。五份源码均通过，逐项核对 40 次查询的名称和依赖。31 项使用三条标准公理，7 项只使用 propext 与 Quot.sound，1 项只使用 propext，1 项不使用公理。输出在[原文对照](Manuscript.md)末尾的表格中。
- 07:58:32 `Dense.Inputs` 的 1746 个奇偶组模块全部完成重放，退出码 0。最后一项 `Q9990` 有 1008 个声明，其中 1005 条定理。此组重放共 909126 个声明，含 903888 条定理。
- 07:59:16 重新用 Lean 提取默认入口导入清单及单列实现名单，与原清单完全一致。按模块名核对全部成功记录，导入的本地模块与成功记录一一对应，所有声明数相符。逐项检查重放数加单列数等于总声明数，所有单列实现均与 70 个模块中的 101 项名单匹配。表中定理数与 `ProofDependencies` 以全部本地定理为起点时的计数一致。[完整结果](Replay.txt) 18918 行，共 1553023 个声明，重放 1552922 个，含 1510039 条定理。其余 101 项为编译器生成的递归实现。没有未处理的重放失败。
- 08:01 再次核对 Lean 4.24.0 的提交和 9 项依赖锁定版本，全部相同。再次核对主稿、修正版同名 PDF、原快照压缩包、工程外的 10944 个文件，以及工程内原有的 7424 份文件。原材料散列无变化，原工程的差异仍只有 [Snapshot.md](Snapshot.md) 中列出的 8 份。
- 08:04:55 内核重放结束后，从同一工程再运行一次 `source .work/env`、`export LEAN_NUM_THREADS=2` 和 `lake build`，用时 5 分 29.6 秒，退出码 0。[构建输出](BuildAfterReplay.txt) 末行显示全部 22205 项成功。此次复用已核验产物。将 1844 条非致命警告排序后与首次合并时的警告逐行比较，完全一致。无未完成证明警告。
- 08:07 按合并稿和修正版附录逐一复核目标语句、覆盖端点、面积换算和两个极区文件。新增独立验收文件 [CheckIntegrability.lean](CheckIntegrability.lean)。它从有限集的归一化结论推出只含 Mathlib 对象的命题，在同一个积分恒等式旁明确证明可积性。独立表述已通过首次类型检查，另行查询命名定理的递归公理依赖。
- 08:08:33 逐个核对当前构建的 18918 个本地导入，各输出均早于重放清单。所有 17 个 `Span` 的单次证明按顺序恰为 127 至 999，同一范围的 873 个 `C` 和 1746 个 `Q` 均已核对。08:08:53 增补独立验收文件后，源码清单 27536 项全量核对通过，含 27533 个 Lean 源文件和 3 个构建与版本文件，合计 80389095613 字节。默认构建的输入与主定理依赖均未改动。
- 08:12:57 `lake env lean -s 196608 Docs/CheckIntegrability.lean` 用时 5 分 34.6 秒，退出码 0。命名定理 `SphericalDesigns.ManuscriptChecks.exact_paper_statement_with_integrability` 的[输出](CheckIntegrability.txt)包含有限集、整数基数、对每个合格实多项式的可积性和显式概率面积求积等式。另行查询该定理的传递公理依赖，只有 propext、Classical.choice 和 Quot.sound。该文件仅作独立验收，原有库及全部 19 项主审计未修改。
