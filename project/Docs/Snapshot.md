# 与原快照的差异

本工作沿用 `source-snapshot-de13e780/project`。原始压缩包 `../snapshot.zip` 的 SHA-256 为 `de13e7802e0c2ccbddb7f06d099cfe1fdd354fc3f062dc71147963ed68fc3d0b`。同级 `../README.md` 描述了接续前的数学进展。当前证明入口为 [MainTheorem.lean](../SphericalDesigns/MainTheorem.lean)。

使用 `../SHA256SUMS.txt` 核对时，工程以外的 10944 个文件全部匹配，包含独立的 `finite-audit/`。工程中原有的 7424 个文件全部保留，7416 个内容未变。下表涵盖改过的 8 个文件，逐行修改见 [Inherited.diff](Inherited.diff)。这些修改和新引入的证明共同构成当前结果，仅应用这份差异文件无法复制新证明。

| 原有文件 | 改动 |
|---|---|
| [SphericalDesigns.lean](../SphericalDesigns.lean) | 加入全称主定理、面积坐标公式和补全后的证明模块，保留原有导入 |
| [lakefile.toml](../lakefile.toml) | 登记快照已有的 `SpinShell`，增加只负责数据读取的 `DenseReaders`。工具链与锁定版本保持不变 |
| [Box954/CanonicalTrial.lean](../SphericalDesigns/Box954/CanonicalTrial.lean) | 把 `polygonAngle` 移到 [PolygonAngles](../SphericalDesigns/PolygonAngles.lean)，保持命名空间和定义 |
| [Box954/SourceFourier.lean](../SphericalDesigns/Box954/SourceFourier.lean) | 把 `anchorAngle` 和 `phaseat` 移到通用的多边形模块，见 [PolygonPhase](../SphericalDesigns/PolygonPhase.lean) |
| [RealFiniteRing.lean](../SphericalDesigns/RealFiniteRing.lean) | 直接导入通用相位引理 |
| [StaggeredYoung.lean](../SphericalDesigns/StaggeredYoung.lean) | 直接导入多边形角度定义 |
| [WindTail/CapLedger.lean](../SphericalDesigns/WindTail/CapLedger.lean) | 明确 `Real.sin_le` 参数为 \(h/(4L)\)，去掉冗余导入和已无目标的证明步骤，接通极区点数和逐点估计 |
| [WindTail/NativeCapSum.lean](../SphericalDesigns/WindTail/NativeCapSum.lean) | 明确 `PhysicalMass954` 下的实际计数、误差和系数名称，消除有限下标比较的解析歧义，完成极区损失求和 |

[传输清单](LeanSources.sha256) 列出了当前证明、候选数据和审计源码。相对原清单，所列 27533 个 Lean 文件中有 7222 个原路径和 20311 个新路径。另列三个构建与版本文件。清单包含默认入口以外的试算文件。证明所需模块由导入关系决定。原稿和补充证明的数学对应关系见 [Manuscript.md](Manuscript.md)。

从工程目录可以只读核对快照外围材料、原有文件的差异及交付源码。

```bash
sha256sum ../snapshot.zip
(cd .. && awk 'index($2, "project/") != 1 {print}' SHA256SUMS.txt | sha256sum --check --quiet -)
git apply --no-index --reverse --check Docs/Inherited.diff
sha256sum --check --quiet Docs/LeanSources.sha256
```

`git apply` 上的 `--check` 只核对差异与当前文件是否相容，保留这个参数就不会修改文件。恢复原文时可直接查看压缩包中的对应条目。
