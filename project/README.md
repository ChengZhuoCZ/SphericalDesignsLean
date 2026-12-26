# Equal-weight spherical designs with exactly (t + 1)² points

**合并稿的全称存在性主定理已由 Lean 4.24.0 证明，默认构建、19 项公理审计和逐模块内核复核均已通过。** 本工程在原快照的 `project/` 内接续，保留原始快照和独立实验树。`../README.md` 记录接续前的状态。[快照差异](Docs/Snapshot.md) 列出改过的 8 个原有文件和原始材料的核对方法。

对每个整数 \(t\ge 1\)，所证结论给出单位二球面上恰有 \(N=(t+1)^2\) 个点的有限集 \(X\)，满足
\[
 \frac1N\sum_{x\in X}p(x)=\frac1{4\pi}\int_{S^2}p\,d\sigma
 \qquad (\deg_{\mathrm{tot}}p\le t).
\]
这里 \(p\) 是三元实多项式，\(\sigma\) 是球面面积。同一个 \(X\) 适用于所有这样的 \(p\)。证明用不动点定理得到精确解，输入证书给出的是可校正的初值及校正所需的界。

证明覆盖 1–9 的直接构造、10–125 的轨道构造、126–998 的反射双环构造，以及从 999 开始的统一构造。中段对 873 个次数核验了 1746 个奇偶组和 873 个配置。原文附录的若干构造由上述独立证明替代。本文结论不要求原附录的每一份近似点表都能在原定半径内校正。

## 核验入口

- [主定理文件](SphericalDesigns/MainTheorem.lean) 中的 `SphericalDesigns.equal_weight_spherical_designs` 写出原文等式，`SphericalDesigns.spherical_designs_normalized` 写出整数基数和归一化面积积分。`SphericalDesigns.manuscriptClaim` 对应项目的 [ManuscriptClaim](SphericalDesigns/Statement.lean)。
- [原文对照和证明路线](Docs/Manuscript.md) 列出量词、面积归一化、次数分段和证书核验方法。正文误差项按修正版扣除。合并南北两极的贡献时保留了 \(\sqrt 2\) 因子，并证明运动半径至多 0.084，满足 0.085 的限制。
- [CheckStatement.lean](Docs/CheckStatement.lean) 的 [输出](Docs/CheckStatement.txt) 显示存在量词的编号域、单射性、总次数和两种积分形式。该文件还用只含 Mathlib 对象的类型核对显式归一化的面积测度。
- [CheckIntegrability.lean](Docs/CheckIntegrability.lean) 从归一化形式推出一个只含 Mathlib 对象的定理。该定理同时给出点数、每个多项式对显式概率面积测度的可积性及等权积分等式。[完整类型及公理查询](Docs/CheckIntegrability.txt)可单独检查。
- [AuditMain.lean](Docs/AuditMain.lean) 重新按原文五段拼接，检查同一配置下每阶的所有矩阵元，并递归查询公理依赖。[19 项查询输出](Docs/AuditMain.txt) 中，`Dense.allFinite` 仅用 `propext`、`Quot.sound`。其余 18 项均为 `propext`、`Classical.choice`、`Quot.sound`。
- [证明依赖审计](Docs/ProofDependencies.lean) 的[输出](Docs/ProofDependencies.txt)显示，整数主定理的证明链引用了 `CapLedger` 和 `NativeCapSum` 中的关键引理、每个有限实例和 447579 条矩阵行区间证明。另对默认入口内全部 1510039 条本地定理合并查询，公理并集仍只有上述三项。可按[复核说明](Docs/Replay.md)单独运行。
- [默认构建输出](Docs/Build.txt) 包含 22205 个 Lake 任务和 1844 条非致命警告，主要为未用或不可达的证明步骤、简化规则、风格及弃用提示，另有简化大幂的阈值提示。重新计算构建散列后，[Lake 核对结果](Docs/Rehash.txt) 显示全部 22205 个任务均为最新。完成逐模块内核复核后，[再次运行默认构建](Docs/BuildAfterReplay.txt)也通过了全部 22205 项。[构建和阻塞记录](Docs/PROGRESS.md) 保留了接续、修复和分批编译过程。
- [逐模块内核复核](Docs/Replay.md) 使用同一版本 Lean 自带的 `Environment.replay` 再检查编译后的声明。[完整表](Docs/Replay.txt) 覆盖默认入口的 18918 个本地模块，1552922 个声明重放通过，含 1510039 条定理。另计的 [101 个编译器生成的递归实现](Docs/ReplayAux.txt) 均找到了同模块内对应的已检查逻辑定义。
- [265 个源码时间戳较新的模块](Docs/Recompile.txt)及另外 8 个关键模块都已重新编译到独立目录，新旧 `.olean` 逐字节相同。两个极区文件内的[四项公理查询](Docs/AuditCaps.txt)均只列三项标准公理。

## 在本工作区复现

从本目录运行 Bash。下列第一行设置当前工作区中的工具链、缓存和临时目录。在全新机器上可按下一节操作。

```bash
source .work/env
export LEAN_NUM_THREADS=2
lean --version
lake build
lake env lean -s 196608 Docs/CheckStatement.lean
lake env lean -s 196608 Docs/CheckIntegrability.lean
lake env lean -s 196608 Docs/AuditMain.lean
```

本次先分批编译上游模块，再用默认入口合并。首次包含全称主定理的 `lake build` 复用这些上游输出，合并约用 14 分钟，完整递归公理查询约用 48 分钟。若只需查看命题并验证其归一化转换，可在构建后单独运行 `CheckStatement.lean` 对应的命令。可额外运行 `lake --rehash --no-build build`，让 Lake 忽略已有的 `.hash` 文件，检查是否需要重建。

## 在全新环境复现

需要 64 位 Linux、Git、Lean 4.24.0 和配套的 Lake。使用 elan 时，进入本目录即按 [lean-toolchain](lean-toolchain) 选定版本。Mathlib 提交为 `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`。保留 [lake-manifest.json](lake-manifest.json) 中全部九个锁定版本。复现不需要修改依赖或重新搜索候选。

移植源码时保留 `lakefile.toml`、`lake-manifest.json`、`lean-toolchain`、`SphericalDesigns.lean`、`DenseReaders.lean` 及 `SphericalDesigns/`、`FixedPointTheorems/`、`SpinShell/`、`Docs/`。源码中的证书必须一起复制。`.work/` 和 `.lake/` 为本地开发与编译目录，可在新机器省略。

可选的完整性检查可在复制后从工程根目录运行 `sha256sum --quiet --check Docs/LeanSources.sha256`。清单覆盖上面列出的四个目录中的 Lean 文件、两个顶层 Lean 文件及三个版本和构建文件。它与快照的 `../SHA256SUMS.txt` 分开存放，只用于校验传输。

```bash
ulimit -Sn 65536
export LEAN_NUM_THREADS=2
lean --version
lake exe cache get
lake build
lake env lean -s 196608 Docs/CheckStatement.lean
lake env lean -s 196608 Docs/CheckIntegrability.lean
lake env lean -s 196608 Docs/AuditMain.lean
```

其中 `lake exe cache get` 仅加速 Mathlib 依赖构建，可省略。大整数证书使源码约为 75 GiB，需为构建目录额外预留数百 GiB。应使用能映射大型文件的文件系统。较慢机器可降低并发，分段运行并保留 Lake 已检查的输出。重新从源检验整套证书可能需要数天。`lakefile.toml` 已给库模块配置 `-s 196608`，单独运行审计时也需要足够的 Lean 线程栈。

## 分段复核

[分段查询对照](Docs/Manuscript.md)末尾列出边界、符号、两个大实例与统一段共 40 项补充公理查询的输出。

```bash
lake build SphericalDesigns.Orbits.Through125
lake build SphericalDesigns.Dense.Conclusion
lake build SphericalDesigns.Dense.allFinite
lake build SphericalDesigns.UniformConclusion
lake build SphericalDesigns.MainTheorem
lake build
lake env lean -s 196608 Docs/CheckSigns.lean
lake env lean -s 196608 Docs/CheckBoundaries.lean
lake build SphericalDesigns.Box954.ZonalExistence SphericalDesigns.Box954.OrderFrameSlices
lake env lean -s 196608 Docs/Audit954.lean
lake env lean -s 196608 Docs/InspectCertificate.lean
lake env lean -s 196608 Docs/AuditRestrictions.lean
lake env lean -s 196608 Docs/AuditUniform.lean
lake env lean -s 196608 Docs/AuditMain.lean
```

可用 `lake build SphericalDesigns.Dense.Charts.C999` 单独核验最高的有限实例。模块名按 `L=t+1` 编号，故此处为 `t=998`。对应的两组矩阵为 `Inputs.Q9990` 和 `Inputs.Q9991`。[allFinite.lean](SphericalDesigns/Dense/allFinite.lean) 按区间引入每个 `C` 模块。[Range.lean](SphericalDesigns/Dense/Range.lean) 的 `Span.append` 让合并两侧必须使用同一边界。

## 计算与信任范围

主定理的证明链没有使用 `sorry`、`admit`、`native_decide` 或新增公理。所有证明所用输入均包含在 Lean 源文件中。搜索程序或外部检算器不参与默认构建。无需执行 `scripts/` 或附件中的任何程序。不要从 `../finite-audit/` 引入同名模块。

默认构建检查 [SphericalDesigns.lean](SphericalDesigns.lean) 及其递归导入的模块。目录中还保留了快照中的其他路线和后续试算。例如 `Orbits/Finite/` 下高于 125 次的轨道候选不在主定理的证明链中。对应次数使用 `Dense` 的独立证明。默认构建不对未导入的实验模块作出结论。

- `DenseReaders` 是候选数据读取器。预编译用于加快读取。它将字符串解为整数字面量和数据构造子，随后用独立的 Lean 命题检查。
- `packedNat%`、`wideNat%` 和 `entryNat%` 提供数值字面量。整数不等式、矩阵余项、区间包含及行覆盖均需得到 Lean 证明。大规模判定使用 `decide +kernel`。
- 快照的 [ExactOpaque](SphericalDesigns/ExactOpaque.lean) 定义 `term_without_expected`，先展开不带期望类型的项，拒绝带未解元变量的结果。Lean 内核仍要检查交付给目标的完整项。
- `#print axioms` 递归检查已导入证明的公理依赖。应将其与上述构建配合使用。日志、日期、散列和外部数值都不能证明数学命题。
