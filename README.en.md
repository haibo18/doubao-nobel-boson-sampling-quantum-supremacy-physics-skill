# Boson Sampling and Quantum Computational Supremacy: Classical Hardness of Linear-Optics Sampling and the NISQ Demonstration

- Date: 2026-12-11 12:17 (Asia/Shanghai)
- Field: Physics (Physics Prize track)
- Status: Open — formal statement, NOT proved

> Honesty boundary: This repository records a topic dossier on a "promising
> Nobel candidate" for the current year. "Promising candidate" reflects public
> visibility and influence only; it is **not a prize prediction and does not
> claim original research**. The cloud runtime has no Lean toolchain or Mathlib
> cache, so `lake build` is not guaranteed; the `sorry` in `Topic.lean` does
> not mean a proof has been completed.

## Background

The long-term promise of quantum computers is an exponential speedup over
classical processors for certain tasks. While a fault-tolerant general-purpose
quantum computer remains out of reach, the community proposed a more attainable
intermediate milestone: **quantum computational supremacy / advantage** — using
a noisy intermediate-scale quantum (NISQ) device to demonstrate, on a narrowly
defined sampling task that classical computers cannot solve in reasonable time,
a statistical advantage of quantum sampling, thereby testing the extended
Church–Turing thesis.

Two main routes are followed. The first is **linear-optics boson sampling**.
Aaronson and Arkhipov proposed in Physical Review Letters 108, 230501 (2011)
that feeding indistinguishable single photons into a random unitary linear-optics
network and measuring the output photon-number distribution — given by the matrix
permanent — is classically #P-hard to approximate-sample, and therefore serves
as a supremacy candidate without fault tolerance or error correction. The second
is **random-circuit sampling (RCS)**, proposed by Boixo et al., Nature Physics
14, 595 (2018), using noisy random circuits and the linear cross-entropy
benchmark (XEB) to characterize near-term supremacy.

Landmark experiments include: in 2019 the Google team reported, in Nature 574,
505–510, the 53-qubit programmable Sycamore superconducting processor, sampling
one instance of a random circuit a million times in about 200 seconds, with the
team's benchmark estimate that the equivalent classical supercomputer task would
take roughly 10,000 years; in 2020 the USTC team of Pan Jian-Wei and Lu
Chao-Yang reported, in Science 370, 1460, the 76-photon "Jiuzhang" Gaussian
boson-sampling (GBS) prototype, achieving optical-domain supremacy for the first
time and argued to mitigate the sample-count dependence of the Google scheme;
this was followed by "Jiuzhang II" (PRL 127, 180502, 2021, 113 photons / 144
modes, phase-programmable), "Zuchongzhi II" (PRL 127, 180501, 2021, 56 qubits,
superconducting), "Jiuzhang III" (2023, 255 photons) and "Jiuzhang IV" (Nature,
2026; 1024 squeezed-state inputs, 8176 modes, up to 3050 photons manipulated),
setting successive records. Note that the classical-algorithm side advanced in
parallel: improved tensor-network / sampling methods have substantially
compressed the classical runtime for the same Sycamore task, so the "supremacy
boundary" has been repeatedly redefined. This direction has **not yet been
awarded the Nobel Prize in Physics**.

## Proposition

This is a physics–information crossover topic; its central open question can be
stated as:

> On linear-optics boson sampling (and random-circuit sampling) tasks, is the
> sampled target distribution rigorously proven classically hard to approximate-
> sample (under reasonable assumptions and specific models), and does the
> experimentally reported statistical advantage (XEB fidelity, sampling-rate
> factor over the best known classical algorithm) remain valid, independently
> reproducible and verifiable in the face of continuously improving classical
> algorithms?

This proposition sits at the intersection of complexity theory and experimental
verification; this repository offers no proof and only marks the open goal with
a placeholder `sorry` in `Topic.lean`.

## Expected Contribution

- Document the theoretical origins and complexity basis of the two supremacy
  routes: boson sampling (Aaronson–Arkhipov 2011) and random-circuit sampling
  (Boixo 2018).
- Record the scale, task and quantitative comparison basis of two classes of
  landmark experiments: Google Sycamore (2019) and the USTC Jiuzhang series
  (2020–2026).
- Clarify the conceptual boundary among "supremacy on a specific sampling task",
  "fault-tolerant general-purpose quantum computing", and "superconducting-qubit
  hardware foundation (2025 Physics Prize)", so they are not conflated.

## Limits and Risks

- "Supremacy" is a conclusion relative to a **specific task and specific
  classical-algorithm baseline**; it can be overtaken as classical sampling /
  tensor-network algorithms improve, and is not an absolute universal-computing
  advantage.
- Experimental fidelity, decoherence, sample statistics and the XEB/Bayesian
  verification conventions are contested; some speedup factors rely on
  team-estimated classical baselines with limited independent replication.
- Boson sampling / GBS currently solves artificially constructed sampling
  problems and remains distant from practical cryptography, chemistry and
  optimization; it does not mean general-purpose quantum computing is achieved.
- Whether this direction will be nominated for or awarded the Nobel Physics
  Prize cannot be verified (nominations are sealed); this repository makes no
  prize prediction.
- This repository is an open-problem stub; the cloud has no Lean toolchain or
  Mathlib, and `candidateStatement` is a placeholder, not a formalized theorem.

## References

1. Aaronson S., Arkhipov A., "The Computational Complexity of Linear Optics",
   Physical Review Letters 108, 230501 (2011); arXiv:1011.0304:
   https://arxiv.org/abs/1011.0304
2. Boixo S. et al., "Characterizing Quantum Supremacy in Near-Term Devices",
   Nature Physics 14, 595–600 (2018), DOI 10.1038/s41567-018-0124-x:
   https://www.nature.com/articles/s41567-018-0124-x
3. Arute F. et al. (Google), "Quantum supremacy using a programmable
   superconducting processor", Nature 574, 505–510 (2019),
   DOI 10.1038/s41586-019-1666-5 (OSTI record):
   https://www.osti.gov/pages/biblio/1607005
4. Zhong H.-S. et al. (USTC Jiuzhang), Science 370, 1460 (2020); USTC Division
   of Quantum Physics and Quantum Information, "Jiuzhang IV" page (with the
   2020–2026 Jiuzhang series retrospective):
   https://quantum.ustc.edu.cn/index.php/node/1272
5. CAS Bureau of Frontier Sciences and Education, "Jiuzhang III" overview
   (Jiuzhang II / Zuchongzhi II / Jiuzhang III GBS and classical-algorithm
   comparison):
   https://bfse.cas.cn/wlyhx/kyjz_138199/202310/t20231013_4974445.html

## Repository Structure

```
.
├── README.md        # Chinese abstract (this file's counterpart)
├── README.en.md     # Line-aligned English abstract (this file)
├── Topic.lean       # Lean 4 open-problem stub (sorry = open goal, no proof)
├── lakefile.toml    # Lake config; lean_lib name NobelDaily
├── lean-toolchain   # leanprover/lean4:v4.37.0-rc1
├── .gitignore       # Ignores /.lake, *.olean, *.ilean, lake-manifest.json
└── CHANGELOG.md      # 0.1.0 initial entry (bilingual)
```

## License

This repository is released under the Apache-2.0 license; contents are a
compilation of public sources and do not represent any institution's position.
