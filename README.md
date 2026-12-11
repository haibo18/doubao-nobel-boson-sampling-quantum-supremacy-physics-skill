# 玻色采样与量子计算优越性：线性光学采样的经典难解性与 NISQ 演示

- 日期 / date: 2026-12-11 12:17 (Asia/Shanghai)
- 学科 / field: Physics（物理学奖轨道 / Physics Prize track）
- 状态 / status: Open — 形式化表述，未证明 / formal statement, NOT proved

> 诚实边界：本仓库记录的是一个「本年度有望获得诺贝尔奖」的**选题调研**。「有望获奖」是基于公开热度与影响力的选题判断，**不构成获奖预测，不代表原创科研成果**。云端无 Lean 工具链与 Mathlib 缓存，不保证 `lake build` 通过；`Topic.lean` 中的 `sorry` 不代表已完成证明。

## 研究背景

量子计算机的长期承诺是：对某些计算任务，量子处理器相比经典处理器可获得指数级加速。在容错通用量子计算机尚不可行的现阶段，研究界提出了一个更可达成的中间里程碑——**量子计算优越性（quantum computational supremacy / advantage）**：用近含噪声中等规模量子（NISQ）设备，在一个明确定义、且被经典计算机在合理时间内难以求解的特定采样任务上，实验性地展示量子采样的统计优势，以检验扩展的丘奇—图灵论题。

两条主要技术路线：其一为**线性光学玻色采样（Boson Sampling）**。Aaronson 与 Arkhipov 在 2011 年《物理评论快报》（PRL 108, 230501）提出：将不可分辨单光子送入随机幺正线性光学网络，测量各输出模式的光子数分布；该分布由矩阵的 permanent（积和式）给出，对其进行近似采样在经典计算上被认为是 #P-难的，因而无需容错、无需纠错，即可作为量子优越性的候选任务。其二为**随机量子线路采样（Random Circuit Sampling, RCS）**。Boixo 等人 2018 年《自然·物理》（Nat. Phys. 14, 595）提出用噪声随机线路与线性交叉熵基准（XEB）刻画近时代器件的优越性。

里程碑实验包括：2019 年 Google 团队在《自然》（Nature 574, 505–510）发表 Sycamore 53 比特可编程超导处理器，约 200 秒对一个随机线路采样百万次，团队基准估计等价经典超算任务约需一万年；2020 年中国科学技术大学潘建伟、陆朝阳团队在《科学》（Science 370, 1460）发布 76 光子的「九章」高斯玻色采样（GBS）原型机，在光学体系首次实现量子优越性，并被认为缓解了谷歌方案对样本数量的依赖；其后「九章二号」（PRL 127, 180502, 2021，113 光子 144 模式、相位可编程）、「祖冲之二号」（PRL 127, 180501, 2021，56 比特超导）、「九章三号」（2023，255 光子）与「九章四号」（2026 年《自然》，1024 压缩态输入、8176 模式、最高操纵 3050 光子）持续刷新纪录。需要指出，经典算法侧的竞争同步推进：有团队用改进的张量网络/采样算法将 Sycamore 同一任务的经典求解时间大幅压缩，「优越性边界」因此被反复重新定义。本课题方向**迄今尚未获得诺贝尔物理学奖**。

## 待解命题

本课题为物理—信息交叉类议题，其核心开放命题可表述为：

> 在线性光学玻色采样（及随机线路采样）任务上，NISQ 设备所采样的目标分布，是否在数学上被严格证明为近似采样经典难解（在合理假设与特定模型下），且实验所报告的统计优势（XEB 保真度、采样率相对最优经典算法的倍率）是否在不断改进的经典算法面前依然成立、可被独立复现与验证？

该命题属于复杂度理论与实验验证的交叉，本仓库不提供证明，仅以 `Topic.lean` 中的占位 `sorry` 标记为开放目标。

## 预期贡献

- 梳理玻色采样（Aaronson–Arkhipov 2011）与随机线路采样（Boixo 2018）两条优越性路线的理论来源与复杂度依据。
- 记录 Google Sycamore（2019）与 USTC 九章系列（2020–2026）两类里程碑实验的规模、任务与量化对比口径。
- 厘清「量子优越性（特定采样任务）」与「容错通用量子计算」「超导量子比特硬件基础（2025 年物理奖）」之间的概念边界，避免混为一谈。

## 局限与风险

- 「优越性」是相对于**特定任务与特定经典算法基准**的结论，随经典采样/张量网络算法改进而可能被反超，并非绝对的通用算力超越。
- 实验保真度、退相干、样本统计量与 XEB/贝叶斯验证口径存在争议，部分倍率估计依赖团队自估的经典对照，独立复核有限。
- 玻色采样/GBS 目前解决的是人为构造的采样问题，离密码、化学、优化等实用问题仍有距离，不代表通用量子计算已实现。
- 该方向是否会被提名或获得诺贝尔物理学奖无法核实（提名保密），本仓库不作任何获奖预测。
- 本仓库为开放命题 stub，云端无 Lean 工具链与 Mathlib，`candidateStatement` 为占位，不构成形式化定理。

## 关键资料 References

1. Aaronson S., Arkhipov A., "The Computational Complexity of Linear Optics", Physical Review Letters 108, 230501 (2011)；arXiv:1011.0304：https://arxiv.org/abs/1011.0304
2. Boixo S. et al., "Characterizing Quantum Supremacy in Near-Term Devices", Nature Physics 14, 595–600 (2018), DOI 10.1038/s41567-018-0124-x：https://www.nature.com/articles/s41567-018-0124-x
3. Arute F. et al. (Google), "Quantum supremacy using a programmable superconducting processor", Nature 574, 505–510 (2019), DOI 10.1038/s41586-019-1666-5（OSTI 记录）：https://www.osti.gov/pages/biblio/1607005
4. Zhong H.-S. et al. (USTC 九章), Science 370, 1460 (2020)；中国科大量子物理与量子信息研究部「九章四号」页（含九章系列 2020–2026 回顾）：https://quantum.ustc.edu.cn/index.php/node/1272
5. 中国科学院前沿科学与教育局「九章三号」综述（九章二号/祖冲之二号/九章三号 GBS 与经典算法对照）：https://bfse.cas.cn/wlyhx/kyjz_138199/202310/t20231013_4974445.html

## 仓库结构

```
.
├── README.md        # 中文摘要（本文件）
├── README.en.md     # 与中文逐条对齐的英文摘要
├── Topic.lean       # Lean 4 开放命题 stub（sorry 为未完成证明的开放目标）
├── lakefile.toml    # Lake 配置，lean_lib 名 NobelDaily
├── lean-toolchain   # leanprover/lean4:v4.37.0-rc1
├── .gitignore       # 忽略 /.lake、*.olean、*.ilean、lake-manifest.json
└── CHANGELOG.md     # 0.1.0 初始条目（中英双语）
```

## 许可 / License

本仓库以 Apache-2.0 许可发布；内容为公开资料整理，不代表相关机构立场。
